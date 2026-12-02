package PandA

import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Paths}
import scala.collection.mutable
import spinal.core._

object VhdlDropIn {
  private case class ArrayPortInfo(
      name: String,
      length: Int,
      direction: String,
      pkg: String,
      vhdlType: String
  )

  private def collectTaggedVecs(data: Data, acc: mutable.ListBuffer[ArrayPortInfo]): Unit = {
    data match {
      case v: Vec[_] =>
        v.getTag(classOf[VhdlExternalArray]).foreach { tag =>
          val dir =
            if (v.isInput) "in"
            else if (v.isOutput) "out"
            else "inout"
          acc += ArrayPortInfo(v.getName(), v.length, dir, tag.pkg, tag.vhdlType)
        }
      case m: MultiData =>
        m.elements.foreach { case (_, child) => collectTaggedVecs(child, acc) }
      case _ => ()
    }
  }

  def generateVhdl[T <: Component](gen: => T, config: SpinalConfig = Config.spinal): SpinalReport[T] = {
    val report = config.generateVhdl(gen)
    val top    = report.toplevel

    val tagged = mutable.ListBuffer[ArrayPortInfo]()
    top.getGroupedIO(true).foreach(collectTaggedVecs(_, tagged))

    if (tagged.nonEmpty) {
      val topName = top.definitionName
      val vhdPath = report.generatedSourcesPaths.find(_.endsWith(s"$topName.vhd")).getOrElse(
        s"${config.targetDirectory}/$topName.vhd"
      )
      val path = Paths.get(vhdPath)
      val src  = new String(Files.readAllBytes(path), StandardCharsets.UTF_8)

      val entityRe = (s"(?s)(entity\\s+$topName\\s+is\\s+port\\(\\s*)(.*?)(\\s*\\);\\s*end\\s+$topName;)").r
      val m = entityRe.findFirstMatchIn(src).getOrElse(
        throw new RuntimeException(s"VhdlDropIn: could not find entity $topName in $vhdPath")
      )

      val rawPortLines = m.group(2).linesIterator.map(_.trim).filter(_.nonEmpty).toList

      val arrayByElement = mutable.Map[String, (ArrayPortInfo, Int)]()
      for (info <- tagged; i <- 0 until info.length) {
        arrayByElement(s"${info.name}_$i") = (info, i)
      }

      val emittedArrays = mutable.Set[String]()
      val wrapperPorts  = mutable.ListBuffer[String]()
      val portMaps      = mutable.ListBuffer[String]()

      for (line <- rawPortLines) {
        val cleanLine = line.stripSuffix(";")
        val portName  = cleanLine.takeWhile(_ != ':').trim
        arrayByElement.get(portName) match {
          case Some((info, idx)) =>
            if (!emittedArrays.contains(info.name)) {
              emittedArrays += info.name
              wrapperPorts += s"    ${info.name} : ${info.direction} ${info.vhdlType}"
            }
            portMaps += s"      ${portName} => ${info.name}($idx)"
          case None =>
            wrapperPorts += s"    $cleanLine"
            portMaps += s"      $portName => $portName"
        }
      }

      val coreName = s"${topName}_core"
      val renamedSrc = src
        .replaceFirst(s"entity\\s+$topName\\s+is", s"entity $coreName is")
        .replaceFirst(s"end\\s+$topName;", s"end $coreName;")
        .replaceFirst(s"architecture\\s+arch\\s+of\\s+$topName\\s+is", s"architecture arch of $coreName is")

      val pkgs = tagged.map(_.pkg).distinct.map(p => s"use $p.all;").mkString("\n")

      val wrapper =
        s"""
           |library ieee;
           |use ieee.std_logic_1164.all;
           |use ieee.numeric_std.all;
           |
           |library work;
           |$pkgs
           |
           |entity $topName is
           |  port(
           |${wrapperPorts.mkString(";\n")}
           |  );
           |end $topName;
           |
           |architecture wrapper of $topName is
           |begin
           |  u_core : entity work.$coreName
           |    port map(
           |${portMaps.mkString(",\n")}
           |    );
           |end wrapper;
           |""".stripMargin

      Files.write(path, (renamedSrc + wrapper).getBytes(StandardCharsets.UTF_8))
    }

    report
  }
}
