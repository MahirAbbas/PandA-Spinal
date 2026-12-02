-- Generator : SpinalHDL v1.12.3    git head : 591e64062329e5e2e2b81f4d52422948053edb97
-- Component : encoders_top

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all;

package pkg_enum is
  type ssi_slave_state_t is (IDLE,SHIFTING,DATA_VALID,MONOTIME);
  type biss_slave_t_SM_DATA is (STATE_SYNCH,STATE_ACK,STATE_START,STATE_ZERO,STATE_DATA,STATE_nEnW,STATE_CRC,STATE_STOP,STATE_TIMEOUT);
  type endat_slave_state_t is (STATE_IDLE,STATE_LATCH,STATE_MODE,STATE_SKIP,STATE_TURNAROUND,STATE_TCAL,STATE_ERRBIT,STATE_POSN,STATE_CRC,STATE_RECOVERY);
  type ssi_clock_gen_fsm_state_t is (WAIT_START,SYNC_TO_CLK,GEN_MCLK,DEADTIME);
  type biss_master_t_SM_DATA is (STATE_SYNCH,STATE_ACK,STATE_START,STATE_ZERO,STATE_DATA,STATE_nEnW,STATE_CRC,STATE_TIMEOUT);
  type biss_sniffer_biss_fsm_t is (IDLE,ACK,START,WAIT_ZERO,DATA_RANGE,TIMEOUT);
  type endat_master_state_t is (STATE_IDLE,STATE_LATCH,STATE_MODE,STATE_TURNAROUND1,STATE_TURNAROUND2,STATE_TCAL,STATE_ERRBIT,STATE_POSN,STATE_CRC,STATE_RESULT);
  type endat_sniffer_state_t is (STATE_IDLE,STATE_GAP,STATE_MODE,STATE_SKIP,STATE_TURNAROUND1,STATE_TURNAROUND2,STATE_TCAL,STATE_ERRBIT,STATE_POSN,STATE_CRC,STATE_RESULT);

  function pkg_mux (sel : std_logic; one : ssi_slave_state_t; zero : ssi_slave_state_t) return ssi_slave_state_t;
  function pkg_toStdLogicVector_native (value : ssi_slave_state_t) return std_logic_vector;
  function pkg_tossi_slave_state_t_native (value : std_logic_vector(1 downto 0)) return ssi_slave_state_t;
  function pkg_mux (sel : std_logic; one : biss_slave_t_SM_DATA; zero : biss_slave_t_SM_DATA) return biss_slave_t_SM_DATA;
  function pkg_toStdLogicVector_native (value : biss_slave_t_SM_DATA) return std_logic_vector;
  function pkg_tobiss_slave_t_SM_DATA_native (value : std_logic_vector(3 downto 0)) return biss_slave_t_SM_DATA;
  function pkg_mux (sel : std_logic; one : endat_slave_state_t; zero : endat_slave_state_t) return endat_slave_state_t;
  function pkg_toStdLogicVector_native (value : endat_slave_state_t) return std_logic_vector;
  function pkg_toendat_slave_state_t_native (value : std_logic_vector(3 downto 0)) return endat_slave_state_t;
  function pkg_mux (sel : std_logic; one : ssi_clock_gen_fsm_state_t; zero : ssi_clock_gen_fsm_state_t) return ssi_clock_gen_fsm_state_t;
  function pkg_toStdLogicVector_native (value : ssi_clock_gen_fsm_state_t) return std_logic_vector;
  function pkg_tossi_clock_gen_fsm_state_t_native (value : std_logic_vector(1 downto 0)) return ssi_clock_gen_fsm_state_t;
  function pkg_mux (sel : std_logic; one : biss_master_t_SM_DATA; zero : biss_master_t_SM_DATA) return biss_master_t_SM_DATA;
  function pkg_toStdLogicVector_native (value : biss_master_t_SM_DATA) return std_logic_vector;
  function pkg_tobiss_master_t_SM_DATA_native (value : std_logic_vector(2 downto 0)) return biss_master_t_SM_DATA;
  function pkg_mux (sel : std_logic; one : biss_sniffer_biss_fsm_t; zero : biss_sniffer_biss_fsm_t) return biss_sniffer_biss_fsm_t;
  function pkg_toStdLogicVector_native (value : biss_sniffer_biss_fsm_t) return std_logic_vector;
  function pkg_tobiss_sniffer_biss_fsm_t_native (value : std_logic_vector(2 downto 0)) return biss_sniffer_biss_fsm_t;
  function pkg_mux (sel : std_logic; one : endat_master_state_t; zero : endat_master_state_t) return endat_master_state_t;
  function pkg_toStdLogicVector_native (value : endat_master_state_t) return std_logic_vector;
  function pkg_toendat_master_state_t_native (value : std_logic_vector(3 downto 0)) return endat_master_state_t;
  function pkg_mux (sel : std_logic; one : endat_sniffer_state_t; zero : endat_sniffer_state_t) return endat_sniffer_state_t;
  function pkg_toStdLogicVector_native (value : endat_sniffer_state_t) return std_logic_vector;
  function pkg_toendat_sniffer_state_t_native (value : std_logic_vector(3 downto 0)) return endat_sniffer_state_t;
end pkg_enum;

package body pkg_enum is
  function pkg_mux (sel : std_logic; one : ssi_slave_state_t; zero : ssi_slave_state_t) return ssi_slave_state_t is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_tossi_slave_state_t_native (value : std_logic_vector(1 downto 0)) return ssi_slave_state_t is
  begin
    case value is
      when "00" => return IDLE;
      when "01" => return SHIFTING;
      when "10" => return DATA_VALID;
      when "11" => return MONOTIME;
      when others => return IDLE;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : ssi_slave_state_t) return std_logic_vector is
  begin
    case value is
      when IDLE => return "00";
      when SHIFTING => return "01";
      when DATA_VALID => return "10";
      when MONOTIME => return "11";
      when others => return "00";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : biss_slave_t_SM_DATA; zero : biss_slave_t_SM_DATA) return biss_slave_t_SM_DATA is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_tobiss_slave_t_SM_DATA_native (value : std_logic_vector(3 downto 0)) return biss_slave_t_SM_DATA is
  begin
    case value is
      when "0000" => return STATE_SYNCH;
      when "0001" => return STATE_ACK;
      when "0010" => return STATE_START;
      when "0011" => return STATE_ZERO;
      when "0100" => return STATE_DATA;
      when "0101" => return STATE_nEnW;
      when "0110" => return STATE_CRC;
      when "0111" => return STATE_STOP;
      when "1000" => return STATE_TIMEOUT;
      when others => return STATE_SYNCH;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : biss_slave_t_SM_DATA) return std_logic_vector is
  begin
    case value is
      when STATE_SYNCH => return "0000";
      when STATE_ACK => return "0001";
      when STATE_START => return "0010";
      when STATE_ZERO => return "0011";
      when STATE_DATA => return "0100";
      when STATE_nEnW => return "0101";
      when STATE_CRC => return "0110";
      when STATE_STOP => return "0111";
      when STATE_TIMEOUT => return "1000";
      when others => return "0000";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : endat_slave_state_t; zero : endat_slave_state_t) return endat_slave_state_t is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_toendat_slave_state_t_native (value : std_logic_vector(3 downto 0)) return endat_slave_state_t is
  begin
    case value is
      when "0000" => return STATE_IDLE;
      when "0001" => return STATE_LATCH;
      when "0010" => return STATE_MODE;
      when "0011" => return STATE_SKIP;
      when "0100" => return STATE_TURNAROUND;
      when "0101" => return STATE_TCAL;
      when "0110" => return STATE_ERRBIT;
      when "0111" => return STATE_POSN;
      when "1000" => return STATE_CRC;
      when "1001" => return STATE_RECOVERY;
      when others => return STATE_IDLE;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : endat_slave_state_t) return std_logic_vector is
  begin
    case value is
      when STATE_IDLE => return "0000";
      when STATE_LATCH => return "0001";
      when STATE_MODE => return "0010";
      when STATE_SKIP => return "0011";
      when STATE_TURNAROUND => return "0100";
      when STATE_TCAL => return "0101";
      when STATE_ERRBIT => return "0110";
      when STATE_POSN => return "0111";
      when STATE_CRC => return "1000";
      when STATE_RECOVERY => return "1001";
      when others => return "0000";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : ssi_clock_gen_fsm_state_t; zero : ssi_clock_gen_fsm_state_t) return ssi_clock_gen_fsm_state_t is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_tossi_clock_gen_fsm_state_t_native (value : std_logic_vector(1 downto 0)) return ssi_clock_gen_fsm_state_t is
  begin
    case value is
      when "00" => return WAIT_START;
      when "01" => return SYNC_TO_CLK;
      when "10" => return GEN_MCLK;
      when "11" => return DEADTIME;
      when others => return WAIT_START;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : ssi_clock_gen_fsm_state_t) return std_logic_vector is
  begin
    case value is
      when WAIT_START => return "00";
      when SYNC_TO_CLK => return "01";
      when GEN_MCLK => return "10";
      when DEADTIME => return "11";
      when others => return "00";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : biss_master_t_SM_DATA; zero : biss_master_t_SM_DATA) return biss_master_t_SM_DATA is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_tobiss_master_t_SM_DATA_native (value : std_logic_vector(2 downto 0)) return biss_master_t_SM_DATA is
  begin
    case value is
      when "000" => return STATE_SYNCH;
      when "001" => return STATE_ACK;
      when "010" => return STATE_START;
      when "011" => return STATE_ZERO;
      when "100" => return STATE_DATA;
      when "101" => return STATE_nEnW;
      when "110" => return STATE_CRC;
      when "111" => return STATE_TIMEOUT;
      when others => return STATE_SYNCH;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : biss_master_t_SM_DATA) return std_logic_vector is
  begin
    case value is
      when STATE_SYNCH => return "000";
      when STATE_ACK => return "001";
      when STATE_START => return "010";
      when STATE_ZERO => return "011";
      when STATE_DATA => return "100";
      when STATE_nEnW => return "101";
      when STATE_CRC => return "110";
      when STATE_TIMEOUT => return "111";
      when others => return "000";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : biss_sniffer_biss_fsm_t; zero : biss_sniffer_biss_fsm_t) return biss_sniffer_biss_fsm_t is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_tobiss_sniffer_biss_fsm_t_native (value : std_logic_vector(2 downto 0)) return biss_sniffer_biss_fsm_t is
  begin
    case value is
      when "000" => return IDLE;
      when "001" => return ACK;
      when "010" => return START;
      when "011" => return WAIT_ZERO;
      when "100" => return DATA_RANGE;
      when "101" => return TIMEOUT;
      when others => return IDLE;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : biss_sniffer_biss_fsm_t) return std_logic_vector is
  begin
    case value is
      when IDLE => return "000";
      when ACK => return "001";
      when START => return "010";
      when WAIT_ZERO => return "011";
      when DATA_RANGE => return "100";
      when TIMEOUT => return "101";
      when others => return "000";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : endat_master_state_t; zero : endat_master_state_t) return endat_master_state_t is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_toendat_master_state_t_native (value : std_logic_vector(3 downto 0)) return endat_master_state_t is
  begin
    case value is
      when "0000" => return STATE_IDLE;
      when "0001" => return STATE_LATCH;
      when "0010" => return STATE_MODE;
      when "0011" => return STATE_TURNAROUND1;
      when "0100" => return STATE_TURNAROUND2;
      when "0101" => return STATE_TCAL;
      when "0110" => return STATE_ERRBIT;
      when "0111" => return STATE_POSN;
      when "1000" => return STATE_CRC;
      when "1001" => return STATE_RESULT;
      when others => return STATE_IDLE;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : endat_master_state_t) return std_logic_vector is
  begin
    case value is
      when STATE_IDLE => return "0000";
      when STATE_LATCH => return "0001";
      when STATE_MODE => return "0010";
      when STATE_TURNAROUND1 => return "0011";
      when STATE_TURNAROUND2 => return "0100";
      when STATE_TCAL => return "0101";
      when STATE_ERRBIT => return "0110";
      when STATE_POSN => return "0111";
      when STATE_CRC => return "1000";
      when STATE_RESULT => return "1001";
      when others => return "0000";
    end case;
  end;
  function pkg_mux (sel : std_logic; one : endat_sniffer_state_t; zero : endat_sniffer_state_t) return endat_sniffer_state_t is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_toendat_sniffer_state_t_native (value : std_logic_vector(3 downto 0)) return endat_sniffer_state_t is
  begin
    case value is
      when "0000" => return STATE_IDLE;
      when "0001" => return STATE_GAP;
      when "0010" => return STATE_MODE;
      when "0011" => return STATE_SKIP;
      when "0100" => return STATE_TURNAROUND1;
      when "0101" => return STATE_TURNAROUND2;
      when "0110" => return STATE_TCAL;
      when "0111" => return STATE_ERRBIT;
      when "1000" => return STATE_POSN;
      when "1001" => return STATE_CRC;
      when "1010" => return STATE_RESULT;
      when others => return STATE_IDLE;
    end case;
  end;
  function pkg_toStdLogicVector_native (value : endat_sniffer_state_t) return std_logic_vector is
  begin
    case value is
      when STATE_IDLE => return "0000";
      when STATE_GAP => return "0001";
      when STATE_MODE => return "0010";
      when STATE_SKIP => return "0011";
      when STATE_TURNAROUND1 => return "0100";
      when STATE_TURNAROUND2 => return "0101";
      when STATE_TCAL => return "0110";
      when STATE_ERRBIT => return "0111";
      when STATE_POSN => return "1000";
      when STATE_CRC => return "1001";
      when STATE_RESULT => return "1010";
      when others => return "0000";
    end case;
  end;
end pkg_enum;


library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

package pkg_scala2hdl is
  function pkg_extract (that : std_logic_vector; bitId : integer) return std_logic;
  function pkg_extract (that : std_logic_vector; base : unsigned; size : integer) return std_logic_vector;
  function pkg_cat (a : std_logic_vector; b : std_logic_vector) return std_logic_vector;
  function pkg_not (value : std_logic_vector) return std_logic_vector;
  function pkg_extract (that : unsigned; bitId : integer) return std_logic;
  function pkg_extract (that : unsigned; base : unsigned; size : integer) return unsigned;
  function pkg_cat (a : unsigned; b : unsigned) return unsigned;
  function pkg_not (value : unsigned) return unsigned;
  function pkg_extract (that : signed; bitId : integer) return std_logic;
  function pkg_extract (that : signed; base : unsigned; size : integer) return signed;
  function pkg_cat (a : signed; b : signed) return signed;
  function pkg_not (value : signed) return signed;

  function pkg_mux (sel : std_logic; one : std_logic; zero : std_logic) return std_logic;
  function pkg_mux (sel : std_logic; one : std_logic_vector; zero : std_logic_vector) return std_logic_vector;
  function pkg_mux (sel : std_logic; one : unsigned; zero : unsigned) return unsigned;
  function pkg_mux (sel : std_logic; one : signed; zero : signed) return signed;

  function pkg_toStdLogic (value : boolean) return std_logic;
  function pkg_toStdLogicVector (value : std_logic) return std_logic_vector;
  function pkg_toUnsigned (value : std_logic) return unsigned;
  function pkg_toSigned (value : std_logic) return signed;
  function pkg_stdLogicVector (lit : std_logic_vector) return std_logic_vector;
  function pkg_unsigned (lit : unsigned) return unsigned;
  function pkg_signed (lit : signed) return signed;

  function pkg_resize (that : std_logic_vector; width : integer) return std_logic_vector;
  function pkg_resize (that : unsigned; width : integer) return unsigned;
  function pkg_resize (that : signed; width : integer) return signed;

  function pkg_extract (that : std_logic_vector; high : integer; low : integer) return std_logic_vector;
  function pkg_extract (that : unsigned; high : integer; low : integer) return unsigned;
  function pkg_extract (that : signed; high : integer; low : integer) return signed;

  function pkg_shiftRight (that : std_logic_vector; size : natural) return std_logic_vector;
  function pkg_shiftRight (that : std_logic_vector; size : unsigned) return std_logic_vector;
  function pkg_shiftLeft (that : std_logic_vector; size : natural) return std_logic_vector;
  function pkg_shiftLeft (that : std_logic_vector; size : unsigned) return std_logic_vector;

  function pkg_shiftRight (that : unsigned; size : natural) return unsigned;
  function pkg_shiftRight (that : unsigned; size : unsigned) return unsigned;
  function pkg_shiftLeft (that : unsigned; size : natural) return unsigned;
  function pkg_shiftLeft (that : unsigned; size : unsigned) return unsigned;

  function pkg_shiftRight (that : signed; size : natural) return signed;
  function pkg_shiftRight (that : signed; size : unsigned) return signed;
  function pkg_shiftLeft (that : signed; size : natural) return signed;
  function pkg_shiftLeft (that : signed; size : unsigned; w : integer) return signed;

  function pkg_rotateLeft (that : std_logic_vector; size : unsigned) return std_logic_vector;

  function pkg_toString (that : std_logic_vector) return string;
  function pkg_toString (that : unsigned) return string;
  function pkg_toString (that : signed) return string;
end  pkg_scala2hdl;

package body pkg_scala2hdl is
  function pkg_extract (that : std_logic_vector; bitId : integer) return std_logic is
    alias temp : std_logic_vector(that'length-1 downto 0) is that;
  begin
    if bitId >= temp'length then
      return 'U';
    end if;
    return temp(bitId);
  end pkg_extract;

  function pkg_extract (that : std_logic_vector; base : unsigned; size : integer) return std_logic_vector is
    alias temp : std_logic_vector(that'length-1 downto 0) is that;    constant elementCount : integer := temp'length - size + 1;
    type tableType is array (0 to elementCount-1) of std_logic_vector(size-1 downto 0);
    variable table : tableType;
  begin
    for i in 0 to elementCount-1 loop
      table(i) := temp(i + size - 1 downto i);
    end loop;
    if base + size >= elementCount then
      return (size-1 downto 0 => 'U');
    end if;
    return table(to_integer(base));
  end pkg_extract;

  function pkg_cat (a : std_logic_vector; b : std_logic_vector) return std_logic_vector is
    variable cat : std_logic_vector(a'length + b'length-1 downto 0);
  begin
    cat := a & b;
    return cat;
  end pkg_cat;

  function pkg_not (value : std_logic_vector) return std_logic_vector is
    variable ret : std_logic_vector(value'length-1 downto 0);
  begin
    ret := not value;
    return ret;
  end pkg_not;

  function pkg_extract (that : unsigned; bitId : integer) return std_logic is
    alias temp : unsigned(that'length-1 downto 0) is that;
  begin
    if bitId >= temp'length then
      return 'U';
    end if;
    return temp(bitId);
  end pkg_extract;

  function pkg_extract (that : unsigned; base : unsigned; size : integer) return unsigned is
    alias temp : unsigned(that'length-1 downto 0) is that;    constant elementCount : integer := temp'length - size + 1;
    type tableType is array (0 to elementCount-1) of unsigned(size-1 downto 0);
    variable table : tableType;
  begin
    for i in 0 to elementCount-1 loop
      table(i) := temp(i + size - 1 downto i);
    end loop;
    if base + size >= elementCount then
      return (size-1 downto 0 => 'U');
    end if;
    return table(to_integer(base));
  end pkg_extract;

  function pkg_cat (a : unsigned; b : unsigned) return unsigned is
    variable cat : unsigned(a'length + b'length-1 downto 0);
  begin
    cat := a & b;
    return cat;
  end pkg_cat;

  function pkg_not (value : unsigned) return unsigned is
    variable ret : unsigned(value'length-1 downto 0);
  begin
    ret := not value;
    return ret;
  end pkg_not;

  function pkg_extract (that : signed; bitId : integer) return std_logic is
    alias temp : signed(that'length-1 downto 0) is that;
  begin
    if bitId >= temp'length then
      return 'U';
    end if;
    return temp(bitId);
  end pkg_extract;

  function pkg_extract (that : signed; base : unsigned; size : integer) return signed is
    alias temp : signed(that'length-1 downto 0) is that;    constant elementCount : integer := temp'length - size + 1;
    type tableType is array (0 to elementCount-1) of signed(size-1 downto 0);
    variable table : tableType;
  begin
    for i in 0 to elementCount-1 loop
      table(i) := temp(i + size - 1 downto i);
    end loop;
    if base + size >= elementCount then
      return (size-1 downto 0 => 'U');
    end if;
    return table(to_integer(base));
  end pkg_extract;

  function pkg_cat (a : signed; b : signed) return signed is
    variable cat : signed(a'length + b'length-1 downto 0);
  begin
    cat := a & b;
    return cat;
  end pkg_cat;

  function pkg_not (value : signed) return signed is
    variable ret : signed(value'length-1 downto 0);
  begin
    ret := not value;
    return ret;
  end pkg_not;


  -- unsigned shifts
  function pkg_shiftRight (that : unsigned; size : natural) return unsigned is
    variable ret : unsigned(that'length-1 downto 0);
  begin
    if size >= that'length then
      return "";
    else
      ret := shift_right(that,size);
      return ret(that'length-1-size downto 0);
    end if;
  end pkg_shiftRight;

  function pkg_shiftRight (that : unsigned; size : unsigned) return unsigned is
    variable ret : unsigned(that'length-1 downto 0);
  begin
    ret := shift_right(that,to_integer(size));
    return ret;
  end pkg_shiftRight;

  function pkg_shiftLeft (that : unsigned; size : natural) return unsigned is
  begin
    return shift_left(resize(that,that'length + size),size);
  end pkg_shiftLeft;

  function pkg_shiftLeft (that : unsigned; size : unsigned) return unsigned is
  begin
    return shift_left(resize(that,that'length + 2**size'length - 1),to_integer(size));
  end pkg_shiftLeft;

  -- std_logic_vector shifts
  function pkg_shiftRight (that : std_logic_vector; size : natural) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftRight(unsigned(that),size));
  end pkg_shiftRight;

  function pkg_shiftRight (that : std_logic_vector; size : unsigned) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftRight(unsigned(that),size));
  end pkg_shiftRight;

  function pkg_shiftLeft (that : std_logic_vector; size : natural) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftLeft(unsigned(that),size));
  end pkg_shiftLeft;

  function pkg_shiftLeft (that : std_logic_vector; size : unsigned) return std_logic_vector is
  begin
    return std_logic_vector(pkg_shiftLeft(unsigned(that),size));
  end pkg_shiftLeft;

  -- signed shifts
  function pkg_shiftRight (that : signed; size : natural) return signed is
  begin
    return signed(pkg_shiftRight(unsigned(that),size));
  end pkg_shiftRight;

  function pkg_shiftRight (that : signed; size : unsigned) return signed is
  begin
    return shift_right(that,to_integer(size));
  end pkg_shiftRight;

  function pkg_shiftLeft (that : signed; size : natural) return signed is
  begin
    return signed(pkg_shiftLeft(unsigned(that),size));
  end pkg_shiftLeft;

  function pkg_shiftLeft (that : signed; size : unsigned; w : integer) return signed is
  begin
    return shift_left(resize(that,w),to_integer(size));
  end pkg_shiftLeft;

  function pkg_rotateLeft (that : std_logic_vector; size : unsigned) return std_logic_vector is
  begin
    return std_logic_vector(rotate_left(unsigned(that),to_integer(size)));
  end pkg_rotateLeft;

  function pkg_extract (that : std_logic_vector; high : integer; low : integer) return std_logic_vector is
    alias temp : std_logic_vector(that'length-1 downto 0) is that;
  begin
    return temp(high downto low);
  end pkg_extract;

  function pkg_extract (that : unsigned; high : integer; low : integer) return unsigned is
    alias temp : unsigned(that'length-1 downto 0) is that;
  begin
    return temp(high downto low);
  end pkg_extract;

  function pkg_extract (that : signed; high : integer; low : integer) return signed is
    alias temp : signed(that'length-1 downto 0) is that;
  begin
    return temp(high downto low);
  end pkg_extract;

  function pkg_mux (sel : std_logic; one : std_logic; zero : std_logic) return std_logic is
  begin
    if sel = '1' then
      return one;
    else
      return zero;
    end if;
  end pkg_mux;

  function pkg_mux (sel : std_logic; one : std_logic_vector; zero : std_logic_vector) return std_logic_vector is
    variable ret : std_logic_vector(zero'range);
  begin
    if sel = '1' then
      ret := one;
    else
      ret := zero;
    end if;
    return ret;
  end pkg_mux;

  function pkg_mux (sel : std_logic; one : unsigned; zero : unsigned) return unsigned is
    variable ret : unsigned(zero'range);
  begin
    if sel = '1' then
      ret := one;
    else
      ret := zero;
    end if;
    return ret;
  end pkg_mux;

  function pkg_mux (sel : std_logic; one : signed; zero : signed) return signed is
    variable ret : signed(zero'range);
  begin
    if sel = '1' then
      ret := one;
    else
      ret := zero;
    end if;
    return ret;
  end pkg_mux;

  function pkg_toStdLogic (value : boolean) return std_logic is
  begin
    if value = true then
      return '1';
    else
      return '0';
    end if;
  end pkg_toStdLogic;

  function pkg_toStdLogicVector (value : std_logic) return std_logic_vector is
    variable ret : std_logic_vector(0 downto 0);
  begin
    ret(0) := value;
    return ret;
  end pkg_toStdLogicVector;

  function pkg_toUnsigned (value : std_logic) return unsigned is
    variable ret : unsigned(0 downto 0);
  begin
    ret(0) := value;
    return ret;
  end pkg_toUnsigned;

  function pkg_toSigned (value : std_logic) return signed is
    variable ret : signed(0 downto 0);
  begin
    ret(0) := value;
    return ret;
  end pkg_toSigned;

  function pkg_stdLogicVector (lit : std_logic_vector) return std_logic_vector is
    alias ret : std_logic_vector(lit'length-1 downto 0) is lit;
  begin
    return std_logic_vector(ret);
  end pkg_stdLogicVector;

  function pkg_unsigned (lit : unsigned) return unsigned is
    alias ret : unsigned(lit'length-1 downto 0) is lit;
  begin
    return unsigned(ret);
  end pkg_unsigned;

  function pkg_signed (lit : signed) return signed is
    alias ret : signed(lit'length-1 downto 0) is lit;
  begin
    return signed(ret);
  end pkg_signed;

  function pkg_resize (that : std_logic_vector; width : integer) return std_logic_vector is
  begin
    return std_logic_vector(resize(unsigned(that),width));
  end pkg_resize;

  function pkg_resize (that : unsigned; width : integer) return unsigned is
    variable ret : unsigned(width-1 downto 0);
  begin
    if that'length = 0 then
       ret := (others => '0');
    else
       ret := resize(that,width);
    end if;
    return ret;
  end pkg_resize;
  function pkg_resize (that : signed; width : integer) return signed is
    alias temp : signed(that'length-1 downto 0) is that;
    variable ret : signed(width-1 downto 0);
  begin
    if temp'length = 0 then
       ret := (others => '0');
    elsif temp'length >= width then
       ret := temp(width-1 downto 0);
    else
       ret := resize(temp,width);
    end if;
    return ret;
  end pkg_resize;

  function pkg_toString (that : std_logic_vector) return string is
    variable ret : string((that'length-1)/4 downto 0);
    constant chars : string := "0123456789abcdef";
    variable left : natural;
  begin
    for i in ret'range loop
      left := i*4+3;
      if left > that'left then
        left := that'left;
      end if;
      ret(i) := chars(to_integer(unsigned(that(left downto i*4)))+1);
    end loop;
    return "x" & '"' & ret & '"';
  end pkg_toString;
  function pkg_toString (that : unsigned) return string is
  begin
    if that > 0 then
      return pkg_toString(that / 10) & integer'image(to_integer(that mod 10));
    else
      return "";
    end if;
  end pkg_toString;
  function pkg_toString (that : signed) return string is
  begin
    if that < 0 then
      return "-" & pkg_toString(0 - pkg_resize(that, that'length + 1));
    elsif that > 0 then
      return pkg_toString(that / 10) & integer'image(to_integer(that mod 10));
    else
      return "";
    end if;
  end pkg_toString;
end pkg_scala2hdl;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity prescaler is
  port(
    reset_i : in std_logic;
    PERIOD : in std_logic_vector(31 downto 0);
    pulse_o : out std_logic;
    clk_i : in std_logic
  );

end prescaler;

architecture arch of prescaler is

  signal clk_cnt : unsigned(31 downto 0) := pkg_unsigned("00000000000000000000000000000000");
  signal pulse : std_logic;
  signal when_prescaler_l24 : std_logic;
begin
  when_prescaler_l24 <= pkg_toStdLogic(clk_cnt = (unsigned(PERIOD) - pkg_unsigned("00000000000000000000000000000001")));
  pulse_o <= pulse;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        clk_cnt <= pkg_unsigned("00000000000000000000000000000000");
      else
        if when_prescaler_l24 = '1' then
          clk_cnt <= pkg_unsigned("00000000000000000000000000000000");
        else
          clk_cnt <= (clk_cnt + pkg_unsigned("00000000000000000000000000000001"));
        end if;
      end if;
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        pulse <= pkg_toStdLogic(false);
      else
        if when_prescaler_l24 = '1' then
          pulse <= pkg_toStdLogic(true);
        else
          pulse <= pkg_toStdLogic(false);
        end if;
      end if;
    end if;
  end process;

end arch;


--prescaler_2 replaced by prescaler


--prescaler_5 replaced by prescaler


--prescaler_7 replaced by prescaler


--prescaler_10 replaced by prescaler


--prescaler_12 replaced by prescaler


--prescaler_15 replaced by prescaler


--prescaler_17 replaced by prescaler

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity delay_line is
  port(
    data_i : in std_logic_vector(0 downto 0);
    data_o : out std_logic_vector(0 downto 0);
    delay_i : in std_logic_vector(4 downto 0);
    clk_i : in std_logic
  );

end delay_line;

architecture arch of delay_line is
  signal zz_noReset_data : std_logic_vector(0 downto 0);
  signal zz_noReset_data_1 : unsigned(4 downto 0);

  signal noReset_taps_line_0 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_1 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_2 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_3 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_4 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_5 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_6 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_7 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_8 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_9 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_10 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_11 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_12 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_13 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_14 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_15 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_16 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_17 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_18 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_19 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_20 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_21 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_22 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_23 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_24 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_25 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_26 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_27 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_28 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_29 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_30 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_taps_line_31 : std_logic_vector(0 downto 0) := pkg_stdLogicVector("0");
  signal noReset_data : std_logic_vector(0 downto 0);
begin
  zz_noReset_data_1 <= unsigned(delay_i);
  process(zz_noReset_data_1,noReset_taps_line_0,noReset_taps_line_1,noReset_taps_line_2,noReset_taps_line_3,noReset_taps_line_4,noReset_taps_line_5,noReset_taps_line_6,noReset_taps_line_7,noReset_taps_line_8,noReset_taps_line_9,noReset_taps_line_10,noReset_taps_line_11,noReset_taps_line_12,noReset_taps_line_13,noReset_taps_line_14,noReset_taps_line_15,noReset_taps_line_16,noReset_taps_line_17,noReset_taps_line_18,noReset_taps_line_19,noReset_taps_line_20,noReset_taps_line_21,noReset_taps_line_22,noReset_taps_line_23,noReset_taps_line_24,noReset_taps_line_25,noReset_taps_line_26,noReset_taps_line_27,noReset_taps_line_28,noReset_taps_line_29,noReset_taps_line_30,noReset_taps_line_31)
  begin
    case zz_noReset_data_1 is
      when "00000" =>
        zz_noReset_data <= noReset_taps_line_0;
      when "00001" =>
        zz_noReset_data <= noReset_taps_line_1;
      when "00010" =>
        zz_noReset_data <= noReset_taps_line_2;
      when "00011" =>
        zz_noReset_data <= noReset_taps_line_3;
      when "00100" =>
        zz_noReset_data <= noReset_taps_line_4;
      when "00101" =>
        zz_noReset_data <= noReset_taps_line_5;
      when "00110" =>
        zz_noReset_data <= noReset_taps_line_6;
      when "00111" =>
        zz_noReset_data <= noReset_taps_line_7;
      when "01000" =>
        zz_noReset_data <= noReset_taps_line_8;
      when "01001" =>
        zz_noReset_data <= noReset_taps_line_9;
      when "01010" =>
        zz_noReset_data <= noReset_taps_line_10;
      when "01011" =>
        zz_noReset_data <= noReset_taps_line_11;
      when "01100" =>
        zz_noReset_data <= noReset_taps_line_12;
      when "01101" =>
        zz_noReset_data <= noReset_taps_line_13;
      when "01110" =>
        zz_noReset_data <= noReset_taps_line_14;
      when "01111" =>
        zz_noReset_data <= noReset_taps_line_15;
      when "10000" =>
        zz_noReset_data <= noReset_taps_line_16;
      when "10001" =>
        zz_noReset_data <= noReset_taps_line_17;
      when "10010" =>
        zz_noReset_data <= noReset_taps_line_18;
      when "10011" =>
        zz_noReset_data <= noReset_taps_line_19;
      when "10100" =>
        zz_noReset_data <= noReset_taps_line_20;
      when "10101" =>
        zz_noReset_data <= noReset_taps_line_21;
      when "10110" =>
        zz_noReset_data <= noReset_taps_line_22;
      when "10111" =>
        zz_noReset_data <= noReset_taps_line_23;
      when "11000" =>
        zz_noReset_data <= noReset_taps_line_24;
      when "11001" =>
        zz_noReset_data <= noReset_taps_line_25;
      when "11010" =>
        zz_noReset_data <= noReset_taps_line_26;
      when "11011" =>
        zz_noReset_data <= noReset_taps_line_27;
      when "11100" =>
        zz_noReset_data <= noReset_taps_line_28;
      when "11101" =>
        zz_noReset_data <= noReset_taps_line_29;
      when "11110" =>
        zz_noReset_data <= noReset_taps_line_30;
      when others =>
        zz_noReset_data <= noReset_taps_line_31;
    end case;
  end process;

  data_o <= noReset_data;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      noReset_taps_line_0 <= data_i;
      noReset_taps_line_1 <= noReset_taps_line_0;
      noReset_taps_line_2 <= noReset_taps_line_1;
      noReset_taps_line_3 <= noReset_taps_line_2;
      noReset_taps_line_4 <= noReset_taps_line_3;
      noReset_taps_line_5 <= noReset_taps_line_4;
      noReset_taps_line_6 <= noReset_taps_line_5;
      noReset_taps_line_7 <= noReset_taps_line_6;
      noReset_taps_line_8 <= noReset_taps_line_7;
      noReset_taps_line_9 <= noReset_taps_line_8;
      noReset_taps_line_10 <= noReset_taps_line_9;
      noReset_taps_line_11 <= noReset_taps_line_10;
      noReset_taps_line_12 <= noReset_taps_line_11;
      noReset_taps_line_13 <= noReset_taps_line_12;
      noReset_taps_line_14 <= noReset_taps_line_13;
      noReset_taps_line_15 <= noReset_taps_line_14;
      noReset_taps_line_16 <= noReset_taps_line_15;
      noReset_taps_line_17 <= noReset_taps_line_16;
      noReset_taps_line_18 <= noReset_taps_line_17;
      noReset_taps_line_19 <= noReset_taps_line_18;
      noReset_taps_line_20 <= noReset_taps_line_19;
      noReset_taps_line_21 <= noReset_taps_line_20;
      noReset_taps_line_22 <= noReset_taps_line_21;
      noReset_taps_line_23 <= noReset_taps_line_22;
      noReset_taps_line_24 <= noReset_taps_line_23;
      noReset_taps_line_25 <= noReset_taps_line_24;
      noReset_taps_line_26 <= noReset_taps_line_25;
      noReset_taps_line_27 <= noReset_taps_line_26;
      noReset_taps_line_28 <= noReset_taps_line_27;
      noReset_taps_line_29 <= noReset_taps_line_28;
      noReset_taps_line_30 <= noReset_taps_line_29;
      noReset_taps_line_31 <= noReset_taps_line_30;
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      noReset_data <= zz_noReset_data;
    end if;
  end process;

end arch;


--delay_line_1 replaced by delay_line


--delay_line_2 replaced by delay_line


--delay_line_3 replaced by delay_line


--delay_line_4 replaced by delay_line


--delay_line_6 replaced by delay_line

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity prescaler_pos is
  port(
    reset_i : in std_logic;
    PERIOD : in std_logic_vector(31 downto 0);
    pulse_o : out std_logic;
    clk_i : in std_logic
  );

end prescaler_pos;

architecture arch of prescaler_pos is

  signal c_zeros : unsigned(31 downto 0);
  signal clk_cnt : unsigned(31 downto 0) := pkg_unsigned("00000000000000000000000000000000");
  signal period_rollover : unsigned(31 downto 0);
  signal when_prescalerpos_l29 : std_logic;
begin
  c_zeros <= pkg_unsigned("00000000000000000000000000000000");
  period_rollover <= pkg_mux(pkg_toStdLogic(unsigned(PERIOD) < pkg_unsigned("00000000000000000000000000000001")),c_zeros,(unsigned(PERIOD) - pkg_unsigned("00000000000000000000000000000001")));
  pulse_o <= pkg_toStdLogic(clk_cnt = period_rollover);
  when_prescalerpos_l29 <= pkg_toStdLogic(clk_cnt = period_rollover);
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        clk_cnt <= pkg_unsigned("00000000000000000000000000000000");
      else
        if when_prescalerpos_l29 = '1' then
          clk_cnt <= pkg_unsigned("00000000000000000000000000000000");
        else
          clk_cnt <= (clk_cnt + pkg_unsigned("00000000000000000000000000000001"));
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity qencoder is
  port(
    reset_i : in std_logic;
    quad_trans_i : in std_logic;
    quad_dir_i : in std_logic;
    a_o : out std_logic;
    b_o : out std_logic;
    clk_i : in std_logic
  );

end qencoder;

architecture arch of qencoder is

  signal quad_st : std_logic_vector(1 downto 0) := pkg_stdLogicVector("00");
begin
  a_o <= pkg_extract(quad_st,0);
  b_o <= pkg_extract(quad_st,1);
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        quad_st <= pkg_stdLogicVector("00");
      else
        if quad_trans_i = '1' then
          case quad_st is
            when "00" =>
              quad_st <= pkg_mux(quad_dir_i,pkg_stdLogicVector("10"),pkg_stdLogicVector("01"));
            when "01" =>
              quad_st <= pkg_mux(quad_dir_i,pkg_stdLogicVector("00"),pkg_stdLogicVector("11"));
            when "11" =>
              quad_st <= pkg_mux(quad_dir_i,pkg_stdLogicVector("01"),pkg_stdLogicVector("10"));
            when others =>
              quad_st <= pkg_mux(quad_dir_i,pkg_stdLogicVector("11"),pkg_stdLogicVector("00"));
          end case;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity serial_link_detect is
  port(
    reset_i : in std_logic;
    clock_i : in std_logic;
    active_i : in std_logic;
    link_up_o : out std_logic;
    clk_i : in std_logic
  );

end serial_link_detect;

architecture arch of serial_link_detect is

  signal sync_counter : unsigned(9 downto 0);
  signal clock_prev : std_logic;
  signal link_up : std_logic;
  signal clock_rise : std_logic;
  signal when_seriallinkdetect_l35 : std_logic;
  signal when_seriallinkdetect_l43 : std_logic;
  signal when_seriallinkdetect_l56 : std_logic;
begin
  link_up_o <= link_up;
  clock_rise <= (clock_i and (not clock_prev));
  when_seriallinkdetect_l35 <= (not link_up);
  when_seriallinkdetect_l43 <= pkg_toStdLogic(sync_counter = pkg_unsigned("1001110000"));
  when_seriallinkdetect_l56 <= pkg_toStdLogic(sync_counter = pkg_unsigned("1001110000"));
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        link_up <= pkg_toStdLogic(false);
        sync_counter <= pkg_unsigned("0000000000");
        clock_prev <= pkg_toStdLogic(false);
      else
        clock_prev <= clock_i;
        if when_seriallinkdetect_l35 = '1' then
          if clock_i = '1' then
            sync_counter <= (sync_counter + pkg_unsigned("0000000001"));
          else
            sync_counter <= pkg_unsigned("0000000000");
          end if;
          if when_seriallinkdetect_l43 = '1' then
            link_up <= pkg_toStdLogic(true);
            sync_counter <= pkg_unsigned("0000000000");
          end if;
        else
          if active_i = '1' then
            if clock_rise = '1' then
              sync_counter <= pkg_unsigned("0000000000");
            else
              sync_counter <= (sync_counter + pkg_unsigned("0000000001"));
            end if;
            if when_seriallinkdetect_l56 = '1' then
              link_up <= pkg_toStdLogic(false);
              sync_counter <= pkg_unsigned("0000000000");
            end if;
          else
            sync_counter <= pkg_unsigned("0000000000");
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity biss_crc is
  port(
    reset_i : in std_logic;
    bitval_i : in std_logic;
    bitstrb_i : in std_logic;
    crc_o : out std_logic_vector(5 downto 0);
    clk_i : in std_logic
  );

end biss_crc;

architecture arch of biss_crc is

  signal crc : std_logic_vector(5 downto 0);
  signal inv : std_logic;
begin
  inv <= (bitval_i xor pkg_extract(crc,5));
  crc_o <= pkg_not(crc);
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        crc <= pkg_stdLogicVector("000000");
      else
        if bitstrb_i = '1' then
          crc <= pkg_cat(pkg_cat(pkg_extract(crc,4,1),pkg_toStdLogicVector((pkg_extract(crc,0) xor inv))),pkg_toStdLogicVector(inv));
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity endat_crc is
  port(
    reset_i : in std_logic;
    bitval_i : in std_logic;
    bitstrb_i : in std_logic;
    crc_o : out std_logic_vector(4 downto 0);
    clk_i : in std_logic
  );

end endat_crc;

architecture arch of endat_crc is

  signal c_POLY : std_logic_vector(4 downto 0);
  signal crc : std_logic_vector(4 downto 0);
  signal inv : std_logic;
begin
  c_POLY <= pkg_stdLogicVector("01011");
  inv <= (bitval_i xor pkg_extract(crc,4));
  crc_o <= pkg_not(crc);
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        crc <= pkg_stdLogicVector("11111");
      else
        if bitstrb_i = '1' then
          crc <= (pkg_cat(pkg_extract(crc,3,0),pkg_toStdLogicVector(pkg_toStdLogic(false))) xor (c_POLY and pkg_stdLogicVector(inv & inv & inv & inv & inv)));
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity qdecoder is
  port(
    reset : in std_logic;
    a_i : in std_logic;
    b_i : in std_logic;
    quad_reset_o : out std_logic;
    quad_trans_o : out std_logic;
    quad_dir_o : out std_logic;
    clk_i : in std_logic
  );

end qdecoder;

architecture arch of qdecoder is

  signal quad_st_new : std_logic_vector(1 downto 0);
  signal quad_st_old : std_logic_vector(1 downto 0);
  signal quad_trans : std_logic;
  signal quad_dir : std_logic;
  signal ba : std_logic_vector(1 downto 0);
begin
  quad_reset_o <= pkg_toStdLogic(false);
  ba <= pkg_cat(pkg_toStdLogicVector(b_i),pkg_toStdLogicVector(a_i));
  quad_trans_o <= quad_trans;
  quad_dir_o <= quad_dir;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset = '1' then
        quad_st_old <= ba;
        quad_st_new <= ba;
        quad_trans <= pkg_toStdLogic(false);
        quad_dir <= pkg_toStdLogic(false);
      else
        quad_st_new <= ba;
        quad_st_old <= quad_st_new;
        case quad_st_new is
          when "00" =>
            case quad_st_old is
              when "00" =>
                quad_trans <= pkg_toStdLogic(false);
              when "10" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(false);
              when "01" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(true);
              when others =>
                quad_trans <= pkg_toStdLogic(false);
            end case;
          when "01" =>
            case quad_st_old is
              when "01" =>
                quad_trans <= pkg_toStdLogic(false);
              when "00" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(false);
              when "11" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(true);
              when others =>
                quad_trans <= pkg_toStdLogic(false);
            end case;
          when "11" =>
            case quad_st_old is
              when "11" =>
                quad_trans <= pkg_toStdLogic(false);
              when "01" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(false);
              when "10" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(true);
              when others =>
                quad_trans <= pkg_toStdLogic(false);
            end case;
          when others =>
            case quad_st_old is
              when "10" =>
                quad_trans <= pkg_toStdLogic(false);
              when "11" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(false);
              when "00" =>
                quad_trans <= pkg_toStdLogic(true);
                quad_dir <= pkg_toStdLogic(true);
              when others =>
                quad_trans <= pkg_toStdLogic(false);
            end case;
        end case;
        if quad_trans = '1' then
          quad_trans <= pkg_toStdLogic(false);
        end if;
        if quad_dir = '1' then
          quad_dir <= pkg_toStdLogic(false);
        end if;
      end if;
    end if;
  end process;

end arch;


--prescaler_1 replaced by prescaler

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity ssi_clock_gen is
  port(
    reset_i : in std_logic;
    N : in std_logic_vector(7 downto 0);
    CLK_PERIOD : in std_logic_vector(31 downto 0);
    start_i : in std_logic;
    clock_pulse_o : out std_logic;
    active_o : out std_logic;
    busy_o : out std_logic;
    clk_i : in std_logic
  );

end ssi_clock_gen;

architecture arch of ssi_clock_gen is
  signal fsm_serial_clk_presc_PERIOD : std_logic_vector(31 downto 0);
  signal fsm_serial_clk_presc_pulse_o : std_logic;

  signal when_ssiclockgen_l70 : std_logic;
  signal fsm_fsm_state : ssi_clock_gen_fsm_state_t;
  signal fsm_serial_clk : std_logic;
  signal fsm_clock_counter : unsigned(7 downto 0);
  signal fsm_dead_counter : unsigned(10 downto 0);
  signal fsm_active : std_logic;
  signal when_ssiclockgen_l69 : std_logic;
  signal when_ssiclockgen_l71 : std_logic;
  signal when_ssiclockgen_l80 : std_logic;
  signal fsm_busy : std_logic;
begin
  fsm_serial_clk_presc : entity work.prescaler
    port map ( 
      reset_i => reset_i,
      PERIOD => fsm_serial_clk_presc_PERIOD,
      pulse_o => fsm_serial_clk_presc_pulse_o,
      clk_i => clk_i 
    );
  when_ssiclockgen_l70 <= pkg_toStdLogic(true);
  fsm_serial_clk_presc_PERIOD <= pkg_cat(pkg_stdLogicVector("0"),pkg_extract(CLK_PERIOD,31,1));
  when_ssiclockgen_l69 <= (fsm_serial_clk_presc_pulse_o and (not fsm_serial_clk));
  when_ssiclockgen_l71 <= pkg_toStdLogic(fsm_clock_counter = unsigned(N));
  when_ssiclockgen_l80 <= pkg_toStdLogic(fsm_dead_counter = pkg_unsigned("10011100001"));
  fsm_busy <= (not pkg_toStdLogic(fsm_fsm_state = pkg_enum.WAIT_START));
  clock_pulse_o <= fsm_serial_clk;
  active_o <= fsm_active;
  busy_o <= fsm_busy;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        fsm_serial_clk <= pkg_toStdLogic(true);
        fsm_clock_counter <= pkg_unsigned("00000000");
        fsm_dead_counter <= pkg_unsigned("00000000000");
        fsm_active <= pkg_toStdLogic(false);
        fsm_fsm_state <= pkg_enum.WAIT_START;
      else
        case fsm_fsm_state is
          when pkg_enum.WAIT_START =>
            fsm_serial_clk <= pkg_toStdLogic(true);
            fsm_clock_counter <= pkg_unsigned("00000000");
            fsm_dead_counter <= pkg_unsigned("00000000000");
            if start_i = '1' then
              fsm_fsm_state <= pkg_enum.SYNC_TO_CLK;
            end if;
          when pkg_enum.SYNC_TO_CLK =>
            if fsm_serial_clk_presc_pulse_o = '1' then
              fsm_fsm_state <= pkg_enum.GEN_MCLK;
              fsm_serial_clk <= pkg_toStdLogic(false);
            end if;
          when pkg_enum.GEN_MCLK =>
            if fsm_serial_clk_presc_pulse_o = '1' then
              fsm_active <= pkg_toStdLogic(true);
              fsm_serial_clk <= (not fsm_serial_clk);
            end if;
            if when_ssiclockgen_l69 = '1' then
              if when_ssiclockgen_l70 = '1' then
                fsm_clock_counter <= (fsm_clock_counter + pkg_unsigned("00000001"));
              end if;
              if when_ssiclockgen_l71 = '1' then
                fsm_fsm_state <= pkg_enum.DEADTIME;
                fsm_active <= pkg_toStdLogic(false);
              end if;
            end if;
          when others =>
            fsm_dead_counter <= (fsm_dead_counter + pkg_unsigned("00000000001"));
            if when_ssiclockgen_l80 = '1' then
              fsm_fsm_state <= pkg_enum.WAIT_START;
            end if;
        end case;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity shifter_in is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    enable_i : in std_logic;
    clock_i : in std_logic;
    data_i : in std_logic;
    data_o : out std_logic_vector(31 downto 0);
    data_valid_o : out std_logic;
    clk_i : in std_logic
  );

end shifter_in;

architecture arch of shifter_in is

  signal smpl_hold : std_logic_vector(31 downto 0);
  signal valid_prev : std_logic;
  signal data : std_logic_vector(31 downto 0);
  signal data_valid : std_logic;
  signal valid_fall : std_logic;
  signal when_shifterin_l48 : std_logic;
begin
  valid_fall <= ((not enable_i) and valid_prev);
  when_shifterin_l48 <= (pkg_toStdLogic(ENCODING = pkg_stdLogicVector("00")) or pkg_toStdLogic(ENCODING = pkg_stdLogicVector("10")));
  data_o <= data;
  data_valid_o <= data_valid;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        smpl_hold <= pkg_stdLogicVector("00000000000000000000000000000000");
        data <= pkg_stdLogicVector("00000000000000000000000000000000");
        data_valid <= pkg_toStdLogic(false);
      else
        valid_prev <= enable_i;
        data_valid <= pkg_toStdLogic(false);
        if valid_fall = '1' then
          data <= smpl_hold;
          data_valid <= pkg_toStdLogic(true);
          smpl_hold <= pkg_stdLogicVector("00000000000000000000000000000000");
        else
          if enable_i = '1' then
            if clock_i = '1' then
              if when_shifterin_l48 = '1' then
                smpl_hold <= pkg_cat(pkg_extract(smpl_hold,30,0),pkg_toStdLogicVector(data_i));
              else
                smpl_hold <= pkg_cat(pkg_extract(smpl_hold,30,0),pkg_toStdLogicVector((data_i xor pkg_extract(smpl_hold,0))));
              end if;
            end if;
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;


--serial_link_detect_1 replaced by serial_link_detect


--shifter_in_1 replaced by shifter_in


--prescaler_3 replaced by prescaler

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity biss_clock_gen is
  port(
    reset_i : in std_logic;
    N : in std_logic_vector(7 downto 0);
    CLK_PERIOD : in std_logic_vector(31 downto 0);
    start_i : in std_logic;
    enable_cnt_i : in std_logic;
    clock_pulse_o : out std_logic;
    active_o : out std_logic;
    busy_o : out std_logic;
    clk_i : in std_logic
  );

end biss_clock_gen;

architecture arch of biss_clock_gen is
  signal fsm_serial_clk_presc_PERIOD : std_logic_vector(31 downto 0);
  signal fsm_serial_clk_presc_pulse_o : std_logic;

  signal fsm_fsm_state : ssi_clock_gen_fsm_state_t;
  signal fsm_serial_clk : std_logic;
  signal fsm_clock_counter : unsigned(7 downto 0);
  signal fsm_dead_counter : unsigned(11 downto 0);
  signal fsm_active : std_logic;
  signal when_ssiclockgen_l69 : std_logic;
  signal when_ssiclockgen_l71 : std_logic;
  signal when_ssiclockgen_l80 : std_logic;
  signal fsm_busy : std_logic;
begin
  fsm_serial_clk_presc : entity work.prescaler
    port map ( 
      reset_i => reset_i,
      PERIOD => fsm_serial_clk_presc_PERIOD,
      pulse_o => fsm_serial_clk_presc_pulse_o,
      clk_i => clk_i 
    );
  fsm_serial_clk_presc_PERIOD <= pkg_cat(pkg_stdLogicVector("0"),pkg_extract(CLK_PERIOD,31,1));
  when_ssiclockgen_l69 <= (fsm_serial_clk_presc_pulse_o and (not fsm_serial_clk));
  when_ssiclockgen_l71 <= pkg_toStdLogic(fsm_clock_counter = unsigned(N));
  when_ssiclockgen_l80 <= pkg_toStdLogic(fsm_dead_counter = pkg_unsigned("100111000011"));
  fsm_busy <= (not pkg_toStdLogic(fsm_fsm_state = pkg_enum.WAIT_START));
  clock_pulse_o <= fsm_serial_clk;
  active_o <= fsm_active;
  busy_o <= fsm_busy;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        fsm_serial_clk <= pkg_toStdLogic(true);
        fsm_clock_counter <= pkg_unsigned("00000000");
        fsm_dead_counter <= pkg_unsigned("000000000000");
        fsm_active <= pkg_toStdLogic(false);
        fsm_fsm_state <= pkg_enum.WAIT_START;
      else
        case fsm_fsm_state is
          when pkg_enum.WAIT_START =>
            fsm_serial_clk <= pkg_toStdLogic(true);
            fsm_clock_counter <= pkg_unsigned("00000000");
            fsm_dead_counter <= pkg_unsigned("000000000000");
            if start_i = '1' then
              fsm_fsm_state <= pkg_enum.SYNC_TO_CLK;
            end if;
          when pkg_enum.SYNC_TO_CLK =>
            if fsm_serial_clk_presc_pulse_o = '1' then
              fsm_fsm_state <= pkg_enum.GEN_MCLK;
              fsm_serial_clk <= pkg_toStdLogic(false);
            end if;
          when pkg_enum.GEN_MCLK =>
            if fsm_serial_clk_presc_pulse_o = '1' then
              fsm_active <= pkg_toStdLogic(true);
              fsm_serial_clk <= (not fsm_serial_clk);
            end if;
            if when_ssiclockgen_l69 = '1' then
              if enable_cnt_i = '1' then
                fsm_clock_counter <= (fsm_clock_counter + pkg_unsigned("00000001"));
              end if;
              if when_ssiclockgen_l71 = '1' then
                fsm_fsm_state <= pkg_enum.DEADTIME;
                fsm_active <= pkg_toStdLogic(false);
              end if;
            end if;
          when others =>
            fsm_dead_counter <= (fsm_dead_counter + pkg_unsigned("000000000001"));
            if when_ssiclockgen_l80 = '1' then
              fsm_fsm_state <= pkg_enum.WAIT_START;
            end if;
        end case;
      end if;
    end if;
  end process;

end arch;


--biss_crc_1 replaced by biss_crc


--shifter_in_2 replaced by shifter_in

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity shifter_in_3 is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    enable_i : in std_logic;
    clock_i : in std_logic;
    data_i : in std_logic;
    data_o : out std_logic_vector(1 downto 0);
    data_valid_o : out std_logic;
    clk_i : in std_logic
  );

end shifter_in_3;

architecture arch of shifter_in_3 is

  signal smpl_hold : std_logic_vector(1 downto 0);
  signal valid_prev : std_logic;
  signal data : std_logic_vector(1 downto 0);
  signal data_valid : std_logic;
  signal valid_fall : std_logic;
  signal when_shifterin_l48 : std_logic;
begin
  valid_fall <= ((not enable_i) and valid_prev);
  when_shifterin_l48 <= (pkg_toStdLogic(ENCODING = pkg_stdLogicVector("00")) or pkg_toStdLogic(ENCODING = pkg_stdLogicVector("10")));
  data_o <= data;
  data_valid_o <= data_valid;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        smpl_hold <= pkg_stdLogicVector("00");
        data <= pkg_stdLogicVector("00");
        data_valid <= pkg_toStdLogic(false);
      else
        valid_prev <= enable_i;
        data_valid <= pkg_toStdLogic(false);
        if valid_fall = '1' then
          data <= smpl_hold;
          data_valid <= pkg_toStdLogic(true);
          smpl_hold <= pkg_stdLogicVector("00");
        else
          if enable_i = '1' then
            if clock_i = '1' then
              if when_shifterin_l48 = '1' then
                smpl_hold <= pkg_cat(pkg_extract(smpl_hold,0,0),pkg_toStdLogicVector(data_i));
              else
                smpl_hold <= pkg_cat(pkg_extract(smpl_hold,0,0),pkg_toStdLogicVector((data_i xor pkg_extract(smpl_hold,0))));
              end if;
            end if;
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity shifter_in_4 is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    enable_i : in std_logic;
    clock_i : in std_logic;
    data_i : in std_logic;
    data_o : out std_logic_vector(5 downto 0);
    data_valid_o : out std_logic;
    clk_i : in std_logic
  );

end shifter_in_4;

architecture arch of shifter_in_4 is

  signal smpl_hold : std_logic_vector(5 downto 0);
  signal valid_prev : std_logic;
  signal data : std_logic_vector(5 downto 0);
  signal data_valid : std_logic;
  signal valid_fall : std_logic;
  signal when_shifterin_l48 : std_logic;
begin
  valid_fall <= ((not enable_i) and valid_prev);
  when_shifterin_l48 <= (pkg_toStdLogic(ENCODING = pkg_stdLogicVector("00")) or pkg_toStdLogic(ENCODING = pkg_stdLogicVector("10")));
  data_o <= data;
  data_valid_o <= data_valid;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        smpl_hold <= pkg_stdLogicVector("000000");
        data <= pkg_stdLogicVector("000000");
        data_valid <= pkg_toStdLogic(false);
      else
        valid_prev <= enable_i;
        data_valid <= pkg_toStdLogic(false);
        if valid_fall = '1' then
          data <= smpl_hold;
          data_valid <= pkg_toStdLogic(true);
          smpl_hold <= pkg_stdLogicVector("000000");
        else
          if enable_i = '1' then
            if clock_i = '1' then
              if when_shifterin_l48 = '1' then
                smpl_hold <= pkg_cat(pkg_extract(smpl_hold,4,0),pkg_toStdLogicVector(data_i));
              else
                smpl_hold <= pkg_cat(pkg_extract(smpl_hold,4,0),pkg_toStdLogicVector((data_i xor pkg_extract(smpl_hold,0))));
              end if;
            end if;
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;


--serial_link_detect_2 replaced by serial_link_detect


--shifter_in_5 replaced by shifter_in


--shifter_in_6 replaced by shifter_in_3


--shifter_in_7 replaced by shifter_in_4


--biss_crc_2 replaced by biss_crc


--prescaler_4 replaced by prescaler


--endat_crc_1 replaced by endat_crc


--endat_crc_2 replaced by endat_crc


--delay_line_8 replaced by delay_line


--delay_line_9 replaced by delay_line


--delay_line_10 replaced by delay_line


--delay_line_11 replaced by delay_line


--delay_line_12 replaced by delay_line


--delay_line_14 replaced by delay_line


--prescaler_pos_1 replaced by prescaler_pos


--qencoder_1 replaced by qencoder


--serial_link_detect_3 replaced by serial_link_detect


--biss_crc_3 replaced by biss_crc


--endat_crc_3 replaced by endat_crc


--qdecoder_1 replaced by qdecoder


--prescaler_6 replaced by prescaler


--ssi_clock_gen_1 replaced by ssi_clock_gen


--shifter_in_8 replaced by shifter_in


--serial_link_detect_4 replaced by serial_link_detect


--shifter_in_9 replaced by shifter_in


--prescaler_8 replaced by prescaler


--biss_clock_gen_1 replaced by biss_clock_gen


--biss_crc_4 replaced by biss_crc


--shifter_in_10 replaced by shifter_in


--shifter_in_11 replaced by shifter_in_3


--shifter_in_12 replaced by shifter_in_4


--serial_link_detect_5 replaced by serial_link_detect


--shifter_in_13 replaced by shifter_in


--shifter_in_14 replaced by shifter_in_3


--shifter_in_15 replaced by shifter_in_4


--biss_crc_5 replaced by biss_crc


--prescaler_9 replaced by prescaler


--endat_crc_4 replaced by endat_crc


--endat_crc_5 replaced by endat_crc


--delay_line_16 replaced by delay_line


--delay_line_17 replaced by delay_line


--delay_line_18 replaced by delay_line


--delay_line_19 replaced by delay_line


--delay_line_20 replaced by delay_line


--delay_line_22 replaced by delay_line


--prescaler_pos_2 replaced by prescaler_pos


--qencoder_2 replaced by qencoder


--serial_link_detect_6 replaced by serial_link_detect


--biss_crc_6 replaced by biss_crc


--endat_crc_6 replaced by endat_crc


--qdecoder_2 replaced by qdecoder


--prescaler_11 replaced by prescaler


--ssi_clock_gen_2 replaced by ssi_clock_gen


--shifter_in_16 replaced by shifter_in


--serial_link_detect_7 replaced by serial_link_detect


--shifter_in_17 replaced by shifter_in


--prescaler_13 replaced by prescaler


--biss_clock_gen_2 replaced by biss_clock_gen


--biss_crc_7 replaced by biss_crc


--shifter_in_18 replaced by shifter_in


--shifter_in_19 replaced by shifter_in_3


--shifter_in_20 replaced by shifter_in_4


--serial_link_detect_8 replaced by serial_link_detect


--shifter_in_21 replaced by shifter_in


--shifter_in_22 replaced by shifter_in_3


--shifter_in_23 replaced by shifter_in_4


--biss_crc_8 replaced by biss_crc


--prescaler_14 replaced by prescaler


--endat_crc_7 replaced by endat_crc


--endat_crc_8 replaced by endat_crc


--delay_line_24 replaced by delay_line


--delay_line_25 replaced by delay_line


--delay_line_26 replaced by delay_line


--delay_line_27 replaced by delay_line


--delay_line_28 replaced by delay_line


--delay_line_30 replaced by delay_line


--prescaler_pos_3 replaced by prescaler_pos


--qencoder_3 replaced by qencoder


--serial_link_detect_9 replaced by serial_link_detect


--biss_crc_9 replaced by biss_crc


--endat_crc_9 replaced by endat_crc


--qdecoder_3 replaced by qdecoder


--prescaler_16 replaced by prescaler


--ssi_clock_gen_3 replaced by ssi_clock_gen


--shifter_in_24 replaced by shifter_in


--serial_link_detect_10 replaced by serial_link_detect


--shifter_in_25 replaced by shifter_in


--prescaler_18 replaced by prescaler


--biss_clock_gen_3 replaced by biss_clock_gen


--biss_crc_10 replaced by biss_crc


--shifter_in_26 replaced by shifter_in


--shifter_in_27 replaced by shifter_in_3


--shifter_in_28 replaced by shifter_in_4


--serial_link_detect_11 replaced by serial_link_detect


--shifter_in_29 replaced by shifter_in


--shifter_in_30 replaced by shifter_in_3


--shifter_in_31 replaced by shifter_in_4


--biss_crc_11 replaced by biss_crc


--prescaler_19 replaced by prescaler


--endat_crc_10 replaced by endat_crc


--endat_crc_11 replaced by endat_crc


--delay_line_5 replaced by delay_line

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity bitmux is
  port(
    bit_bus_i : in std_logic_vector(127 downto 0);
    bit_o : out std_logic;
    bitmux_sel_i : in std_logic_vector(31 downto 0);
    bit_dly_i : in std_logic_vector(31 downto 0);
    clk_i : in std_logic
  );

end bitmux;

architecture arch of bitmux is
  signal delay_line_inst_delay_i : std_logic_vector(4 downto 0);
  signal delay_line_inst_data_o : std_logic_vector(0 downto 0);

  signal bit_in : std_logic_vector(0 downto 0);
begin
  delay_line_inst : entity work.delay_line
    port map ( 
      data_i => bit_in,
      data_o => delay_line_inst_data_o,
      delay_i => delay_line_inst_delay_i,
      clk_i => clk_i 
    );
  bit_in <= pkg_toStdLogicVector(pkg_mux(pkg_extract(bitmux_sel_i,7),pkg_extract(bitmux_sel_i,0),pkg_extract(bit_bus_i,to_integer(unsigned(pkg_extract(bitmux_sel_i,6,0))))));
  delay_line_inst_delay_i <= pkg_extract(bit_dly_i,4,0);
  bit_o <= pkg_extract(delay_line_inst_data_o,0);
end arch;


--bitmux_1 replaced by bitmux


--bitmux_2 replaced by bitmux


--bitmux_3 replaced by bitmux


--bitmux_4 replaced by bitmux

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity posmux is
  port(
    pos_bus_i_0 : in std_logic_vector(31 downto 0);
    pos_bus_i_1 : in std_logic_vector(31 downto 0);
    pos_bus_i_2 : in std_logic_vector(31 downto 0);
    pos_bus_i_3 : in std_logic_vector(31 downto 0);
    pos_bus_i_4 : in std_logic_vector(31 downto 0);
    pos_bus_i_5 : in std_logic_vector(31 downto 0);
    pos_bus_i_6 : in std_logic_vector(31 downto 0);
    pos_bus_i_7 : in std_logic_vector(31 downto 0);
    pos_bus_i_8 : in std_logic_vector(31 downto 0);
    pos_bus_i_9 : in std_logic_vector(31 downto 0);
    pos_bus_i_10 : in std_logic_vector(31 downto 0);
    pos_bus_i_11 : in std_logic_vector(31 downto 0);
    pos_bus_i_12 : in std_logic_vector(31 downto 0);
    pos_bus_i_13 : in std_logic_vector(31 downto 0);
    pos_bus_i_14 : in std_logic_vector(31 downto 0);
    pos_bus_i_15 : in std_logic_vector(31 downto 0);
    pos_bus_i_16 : in std_logic_vector(31 downto 0);
    pos_bus_i_17 : in std_logic_vector(31 downto 0);
    pos_bus_i_18 : in std_logic_vector(31 downto 0);
    pos_bus_i_19 : in std_logic_vector(31 downto 0);
    pos_bus_i_20 : in std_logic_vector(31 downto 0);
    pos_bus_i_21 : in std_logic_vector(31 downto 0);
    pos_bus_i_22 : in std_logic_vector(31 downto 0);
    pos_bus_i_23 : in std_logic_vector(31 downto 0);
    pos_bus_i_24 : in std_logic_vector(31 downto 0);
    pos_bus_i_25 : in std_logic_vector(31 downto 0);
    pos_bus_i_26 : in std_logic_vector(31 downto 0);
    pos_bus_i_27 : in std_logic_vector(31 downto 0);
    pos_bus_i_28 : in std_logic_vector(31 downto 0);
    pos_bus_i_29 : in std_logic_vector(31 downto 0);
    pos_bus_i_30 : in std_logic_vector(31 downto 0);
    pos_bus_i_31 : in std_logic_vector(31 downto 0);
    posn_o : out std_logic_vector(31 downto 0);
    posmux_sel_i : in std_logic_vector(31 downto 0);
    clk_i : in std_logic
  );

end posmux;

architecture arch of posmux is
  signal zz_posn : std_logic_vector(31 downto 0);
  signal zz_posn_1 : unsigned(4 downto 0);

  signal posn : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
begin
  zz_posn_1 <= unsigned(pkg_extract(posmux_sel_i,4,0));
  process(zz_posn_1,pos_bus_i_0,pos_bus_i_1,pos_bus_i_2,pos_bus_i_3,pos_bus_i_4,pos_bus_i_5,pos_bus_i_6,pos_bus_i_7,pos_bus_i_8,pos_bus_i_9,pos_bus_i_10,pos_bus_i_11,pos_bus_i_12,pos_bus_i_13,pos_bus_i_14,pos_bus_i_15,pos_bus_i_16,pos_bus_i_17,pos_bus_i_18,pos_bus_i_19,pos_bus_i_20,pos_bus_i_21,pos_bus_i_22,pos_bus_i_23,pos_bus_i_24,pos_bus_i_25,pos_bus_i_26,pos_bus_i_27,pos_bus_i_28,pos_bus_i_29,pos_bus_i_30,pos_bus_i_31)
  begin
    case zz_posn_1 is
      when "00000" =>
        zz_posn <= pos_bus_i_0;
      when "00001" =>
        zz_posn <= pos_bus_i_1;
      when "00010" =>
        zz_posn <= pos_bus_i_2;
      when "00011" =>
        zz_posn <= pos_bus_i_3;
      when "00100" =>
        zz_posn <= pos_bus_i_4;
      when "00101" =>
        zz_posn <= pos_bus_i_5;
      when "00110" =>
        zz_posn <= pos_bus_i_6;
      when "00111" =>
        zz_posn <= pos_bus_i_7;
      when "01000" =>
        zz_posn <= pos_bus_i_8;
      when "01001" =>
        zz_posn <= pos_bus_i_9;
      when "01010" =>
        zz_posn <= pos_bus_i_10;
      when "01011" =>
        zz_posn <= pos_bus_i_11;
      when "01100" =>
        zz_posn <= pos_bus_i_12;
      when "01101" =>
        zz_posn <= pos_bus_i_13;
      when "01110" =>
        zz_posn <= pos_bus_i_14;
      when "01111" =>
        zz_posn <= pos_bus_i_15;
      when "10000" =>
        zz_posn <= pos_bus_i_16;
      when "10001" =>
        zz_posn <= pos_bus_i_17;
      when "10010" =>
        zz_posn <= pos_bus_i_18;
      when "10011" =>
        zz_posn <= pos_bus_i_19;
      when "10100" =>
        zz_posn <= pos_bus_i_20;
      when "10101" =>
        zz_posn <= pos_bus_i_21;
      when "10110" =>
        zz_posn <= pos_bus_i_22;
      when "10111" =>
        zz_posn <= pos_bus_i_23;
      when "11000" =>
        zz_posn <= pos_bus_i_24;
      when "11001" =>
        zz_posn <= pos_bus_i_25;
      when "11010" =>
        zz_posn <= pos_bus_i_26;
      when "11011" =>
        zz_posn <= pos_bus_i_27;
      when "11100" =>
        zz_posn <= pos_bus_i_28;
      when "11101" =>
        zz_posn <= pos_bus_i_29;
      when "11110" =>
        zz_posn <= pos_bus_i_30;
      when others =>
        zz_posn <= pos_bus_i_31;
    end case;
  end process;

  posn_o <= posn;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      posn <= pkg_mux(pkg_extract(posmux_sel_i,5),pkg_stdLogicVector("00000000000000000000000000000000"),zz_posn);
    end if;
  end process;

end arch;


--delay_line_7 replaced by delay_line


--bitmux_5 replaced by bitmux

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity qenc is
  port(
    reset_i : in std_logic;
    enable_i : in std_logic;
    posn_i : in std_logic_vector(31 downto 0);
    QPERIOD : in std_logic_vector(31 downto 0);
    QPERIOD_WSTB : in std_logic;
    QSTATE : out std_logic_vector(31 downto 0);
    a_o : out std_logic;
    b_o : out std_logic;
    step_o : out std_logic;
    dir_o : out std_logic;
    clk_i : in std_logic
  );

end qenc;

architecture arch of qenc is
  signal prescalar_inst_pulse_o : std_logic;
  signal qencoder_core_a_o : std_logic;
  signal qencoder_core_b_o : std_logic;

  signal posn_tracker : signed(31 downto 0);
  signal posn_tracking : std_logic;
  signal qenc_dir : std_logic;
  signal qenc_trans : std_logic;
  signal enable : std_logic;
  signal enable_rise : std_logic;
  signal posn : signed(31 downto 0);
  signal when_qenc_l63 : std_logic;
  signal when_qenc_l59 : std_logic;
  signal when_qenc_l77 : std_logic;
begin
  prescalar_inst : entity work.prescaler_pos
    port map ( 
      reset_i => QPERIOD_WSTB,
      PERIOD => QPERIOD,
      pulse_o => prescalar_inst_pulse_o,
      clk_i => clk_i 
    );
  qencoder_core : entity work.qencoder
    port map ( 
      reset_i => reset_i,
      quad_trans_i => qenc_trans,
      quad_dir_i => qenc_dir,
      a_o => qencoder_core_a_o,
      b_o => qencoder_core_b_o,
      clk_i => clk_i 
    );
  step_o <= qenc_trans;
  dir_o <= qenc_dir;
  enable_rise <= (enable_i and (not enable));
  posn <= signed(posn_i);
  when_qenc_l63 <= pkg_toStdLogic(posn_tracker < posn);
  when_qenc_l59 <= (enable and pkg_toStdLogic(posn_tracker /= posn));
  when_qenc_l77 <= pkg_toStdLogic(posn_tracker < posn);
  a_o <= qencoder_core_a_o;
  b_o <= qencoder_core_b_o;
  QSTATE <= pkg_resize(pkg_cat(pkg_toStdLogicVector((enable and posn_tracking)),pkg_toStdLogicVector((enable and (not posn_tracking)))),32);
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      enable <= enable_i;
      if reset_i = '1' then
        posn_tracker <= pkg_signed("00000000000000000000000000000000");
        posn_tracking <= pkg_toStdLogic(false);
        qenc_dir <= pkg_toStdLogic(false);
        qenc_trans <= pkg_toStdLogic(false);
      else
        if enable_rise = '1' then
          posn_tracker <= posn;
          posn_tracking <= pkg_toStdLogic(false);
          qenc_trans <= pkg_toStdLogic(false);
        else
          if when_qenc_l59 = '1' then
            posn_tracking <= pkg_toStdLogic(true);
            if prescalar_inst_pulse_o = '1' then
              qenc_trans <= pkg_toStdLogic(true);
              if when_qenc_l63 = '1' then
                posn_tracker <= (posn_tracker + pkg_signed("00000000000000000000000000000001"));
              else
                posn_tracker <= (posn_tracker - pkg_signed("00000000000000000000000000000001"));
              end if;
            else
              qenc_trans <= pkg_toStdLogic(false);
            end if;
          else
            posn_tracking <= pkg_toStdLogic(false);
            qenc_trans <= pkg_toStdLogic(false);
          end if;
        end if;
        if when_qenc_l77 = '1' then
          qenc_dir <= pkg_toStdLogic(false);
        else
          qenc_dir <= pkg_toStdLogic(true);
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity ssi_slave is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    BITS : in std_logic_vector(7 downto 0);
    posn_i : in std_logic_vector(31 downto 0);
    ssi_sck_i : in std_logic;
    ssi_dat_o : out std_logic;
    clk_i : in std_logic
  );

end ssi_slave;

architecture arch of ssi_slave is
  signal serial_link_detect_inst_link_up_o : std_logic;

  signal fsm_state : ssi_slave_state_t;
  signal serial_clock : std_logic;
  signal serial_clock_prev : std_logic;
  signal shift_clock : std_logic;
  signal mono_counter : unsigned(11 downto 0);
  signal shift_reg : std_logic_vector(31 downto 0);
  signal shift_counter : unsigned(5 downto 0);
  signal link_up : std_logic;
  signal ssi_active : std_logic;
  signal data_prev : std_logic;
  signal ssi_dat : std_logic;
  signal msb_bit : std_logic;
  signal when_ssislave_l72 : std_logic;
  signal when_ssislave_l86 : std_logic;
  signal when_ssislave_l98 : std_logic;
  signal when_ssislave_l109 : std_logic;
  signal when_ssislave_l119 : std_logic;
begin
  serial_link_detect_inst : entity work.serial_link_detect
    port map ( 
      reset_i => reset_i,
      clock_i => serial_clock,
      active_i => ssi_active,
      link_up_o => serial_link_detect_inst_link_up_o,
      clk_i => clk_i 
    );
  ssi_dat_o <= ssi_dat;
  shift_clock <= (serial_clock and (not serial_clock_prev));
  ssi_active <= pkg_toStdLogic(fsm_state = pkg_enum.SHIFTING);
  link_up <= serial_link_detect_inst_link_up_o;
  msb_bit <= pkg_extract(shift_reg,to_integer(pkg_resize((unsigned(BITS) - pkg_unsigned("00000001")),5)));
  when_ssislave_l72 <= (reset_i or (not link_up));
  when_ssislave_l86 <= (not ssi_sck_i);
  when_ssislave_l98 <= (pkg_toStdLogic(ENCODING = pkg_stdLogicVector("00")) or pkg_toStdLogic(ENCODING = pkg_stdLogicVector("10")));
  when_ssislave_l109 <= pkg_toStdLogic(pkg_resize(shift_counter,8) = (unsigned(BITS) + pkg_unsigned("00000001")));
  when_ssislave_l119 <= pkg_toStdLogic(mono_counter = pkg_unsigned("100111000011"));
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      serial_clock <= ssi_sck_i;
      serial_clock_prev <= serial_clock;
      if when_ssislave_l72 = '1' then
        fsm_state <= pkg_enum.IDLE;
        shift_counter <= pkg_unsigned("000000");
        mono_counter <= pkg_unsigned("000000000000");
        ssi_dat <= pkg_toStdLogic(true);
        shift_reg <= pkg_stdLogicVector("00000000000000000000000000000000");
        data_prev <= pkg_toStdLogic(false);
      else
        case fsm_state is
          when pkg_enum.IDLE =>
            shift_counter <= pkg_unsigned("000000");
            mono_counter <= pkg_unsigned("000000000000");
            ssi_dat <= pkg_toStdLogic(true);
            if when_ssislave_l86 = '1' then
              fsm_state <= pkg_enum.SHIFTING;
              shift_reg <= posn_i;
              data_prev <= pkg_toStdLogic(false);
            end if;
          when pkg_enum.SHIFTING =>
            if shift_clock = '1' then
              shift_reg <= pkg_cat(pkg_extract(shift_reg,30,0),pkg_toStdLogicVector(pkg_extract(shift_reg,31)));
              shift_counter <= (shift_counter + pkg_unsigned("000001"));
              if when_ssislave_l98 = '1' then
                ssi_dat <= msb_bit;
              else
                ssi_dat <= (data_prev xor msb_bit);
              end if;
              data_prev <= msb_bit;
            end if;
            if when_ssislave_l109 = '1' then
              fsm_state <= pkg_enum.MONOTIME;
            end if;
          when pkg_enum.MONOTIME =>
            ssi_dat <= pkg_toStdLogic(false);
            mono_counter <= (mono_counter + pkg_unsigned("000000000001"));
            if when_ssislave_l119 = '1' then
              fsm_state <= pkg_enum.IDLE;
            end if;
          when others =>
        end case;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity biss_slave is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    BITS : in std_logic_vector(7 downto 0);
    enable_i : in std_logic;
    GENERATOR_ERROR : in std_logic;
    health_o : out std_logic_vector(31 downto 0);
    posn_i : in std_logic_vector(31 downto 0);
    biss_sck_i : in std_logic;
    biss_dat_o : out std_logic;
    clk_i : in std_logic
  );

end biss_slave;

architecture arch of biss_slave is
  signal biss_crc_inst_reset_i : std_logic;
  signal biss_crc_inst_crc_o : std_logic_vector(5 downto 0);

  signal c_nEnW_size : unsigned(7 downto 0);
  signal c_CRC_size : unsigned(7 downto 0);
  signal c_timeout : unsigned(11 downto 0);
  signal c_MAX_TIMEOUT : unsigned(12 downto 0);
  signal c_nEnW : std_logic_vector(1 downto 0);
  signal SM_DATA : biss_slave_t_SM_DATA;
  signal data_enable : std_logic;
  signal nEnW_enable : std_logic;
  signal nEnW_i : std_logic_vector(1 downto 0);
  signal crc_reset : std_logic := pkg_toStdLogic(true);
  signal biss_dat : std_logic := pkg_toStdLogic(true);
  signal posn_latched : std_logic_vector(31 downto 0);
  signal data_cnt : unsigned(7 downto 0);
  signal timeout_cnt : unsigned(11 downto 0);
  signal sck_timeout_cnt : unsigned(12 downto 0);
  signal health_biss_slave : std_logic_vector(31 downto 0);
  signal frame_bits : unsigned(7 downto 0);
  signal biss_sck_i_regNext : std_logic;
  signal biss_sck_rising_edge : std_logic;
  signal when_bissslave_l68 : std_logic;
  signal when_bissslave_l73 : std_logic;
  signal when_bissslave_l71 : std_logic;
  signal calc_enable_i : std_logic;
  signal when_bissslave_l137 : std_logic;
  signal when_bissslave_l95 : std_logic;
  signal when_bissslave_l95_1 : std_logic;
  signal when_bissslave_l95_2 : std_logic;
  signal zz_biss_dat : std_logic;
  signal when_bissslave_l186 : std_logic;
  signal when_bissslave_l190 : std_logic;
  signal when_bissslave_l196 : std_logic;
  signal when_bissslave_l95_3 : std_logic;
  signal when_bissslave_l209 : std_logic;
  signal when_bissslave_l95_4 : std_logic;
  signal when_bissslave_l221 : std_logic;
  signal when_bissslave_l95_5 : std_logic;
  signal when_bissslave_l95_6 : std_logic;
  signal when_bissslave_l241 : std_logic;
begin
  biss_crc_inst : entity work.biss_crc
    port map ( 
      reset_i => biss_crc_inst_reset_i,
      bitval_i => biss_dat,
      bitstrb_i => calc_enable_i,
      crc_o => biss_crc_inst_crc_o,
      clk_i => clk_i 
    );
  c_nEnW_size <= pkg_unsigned("00000010");
  c_CRC_size <= pkg_unsigned("00000110");
  c_timeout <= pkg_unsigned("100111000100");
  c_MAX_TIMEOUT <= pkg_unsigned("1001110001000");
  c_nEnW <= pkg_stdLogicVector("11");
  biss_dat_o <= biss_dat;
  health_o <= health_biss_slave;
  frame_bits <= ((unsigned(BITS) + c_nEnW_size) + c_CRC_size);
  biss_sck_rising_edge <= (biss_sck_i and (not biss_sck_i_regNext));
  when_bissslave_l68 <= pkg_toStdLogic(SM_DATA = pkg_enum.STATE_SYNCH);
  when_bissslave_l73 <= pkg_toStdLogic(timeout_cnt /= c_timeout);
  when_bissslave_l71 <= pkg_toStdLogic(SM_DATA = pkg_enum.STATE_TIMEOUT);
  biss_crc_inst_reset_i <= (reset_i or crc_reset);
  when_bissslave_l137 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l95 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l95_1 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l95_2 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  zz_biss_dat <= pkg_extract(posn_latched,to_integer(pkg_resize((data_cnt - pkg_unsigned("00001001")),5)));
  when_bissslave_l186 <= (pkg_toStdLogic(ENCODING = pkg_stdLogicVector("00")) or pkg_toStdLogic(ENCODING = pkg_stdLogicVector("10")));
  when_bissslave_l190 <= pkg_toStdLogic(data_cnt = frame_bits);
  when_bissslave_l196 <= pkg_toStdLogic(data_cnt = pkg_unsigned("00001001"));
  when_bissslave_l95_3 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l209 <= pkg_toStdLogic(data_cnt = pkg_unsigned("00000111"));
  when_bissslave_l95_4 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l221 <= pkg_toStdLogic(data_cnt = pkg_unsigned("00000001"));
  when_bissslave_l95_5 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l95_6 <= pkg_toStdLogic(sck_timeout_cnt = pkg_unsigned("0000000000000"));
  when_bissslave_l241 <= pkg_toStdLogic(timeout_cnt = c_timeout);
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        biss_dat <= pkg_toStdLogic(true);
        crc_reset <= pkg_toStdLogic(true);
      else
        case SM_DATA is
          when pkg_enum.STATE_SYNCH =>
            if enable_i = '1' then
              if biss_sck_rising_edge = '1' then
                crc_reset <= pkg_toStdLogic(true);
                biss_dat <= pkg_toStdLogic(true);
              else
                if when_bissslave_l137 = '1' then
                  biss_dat <= pkg_toStdLogic(true);
                  crc_reset <= pkg_toStdLogic(true);
                else
                  biss_dat <= pkg_toStdLogic(true);
                end if;
              end if;
            else
              biss_dat <= pkg_toStdLogic(true);
              crc_reset <= pkg_toStdLogic(true);
            end if;
          when pkg_enum.STATE_ACK =>
            if biss_sck_rising_edge = '1' then
              crc_reset <= pkg_toStdLogic(false);
              biss_dat <= pkg_toStdLogic(false);
            else
              if when_bissslave_l95 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_START =>
            if biss_sck_rising_edge = '1' then
              biss_dat <= pkg_toStdLogic(true);
            else
              if when_bissslave_l95_1 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_ZERO =>
            if biss_sck_rising_edge = '1' then
              biss_dat <= pkg_toStdLogic(false);
            else
              if when_bissslave_l95_2 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_DATA =>
            if biss_sck_rising_edge = '1' then
              if when_bissslave_l186 = '1' then
                biss_dat <= zz_biss_dat;
              else
                if when_bissslave_l190 = '1' then
                  biss_dat <= zz_biss_dat;
                else
                  biss_dat <= (zz_biss_dat xor pkg_extract(posn_latched,to_integer(pkg_resize((data_cnt - pkg_unsigned("00001000")),5))));
                end if;
              end if;
            else
              if when_bissslave_l95_3 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_nEnW =>
            if biss_sck_rising_edge = '1' then
              biss_dat <= pkg_extract(nEnW_i,to_integer(pkg_resize((data_cnt - pkg_unsigned("00000111")),1)));
            else
              if when_bissslave_l95_4 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_CRC =>
            if biss_sck_rising_edge = '1' then
              biss_dat <= pkg_extract(biss_crc_inst_crc_o,to_integer(pkg_resize((data_cnt - pkg_unsigned("00000001")),3)));
            else
              if when_bissslave_l95_5 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_STOP =>
            if biss_sck_rising_edge = '1' then
              biss_dat <= pkg_toStdLogic(false);
            else
              if when_bissslave_l95_6 = '1' then
                biss_dat <= pkg_toStdLogic(true);
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when others =>
            biss_dat <= pkg_toStdLogic(false);
            if when_bissslave_l241 = '1' then
              biss_dat <= pkg_toStdLogic(true);
            end if;
        end case;
      end if;
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      nEnW_i <= pkg_cat(pkg_toStdLogicVector((not GENERATOR_ERROR)),pkg_toStdLogicVector(pkg_extract(c_nEnW,0)));
      biss_sck_i_regNext <= biss_sck_i;
      if when_bissslave_l68 = '1' then
        timeout_cnt <= pkg_unsigned("000000000000");
      else
        if when_bissslave_l71 = '1' then
          if when_bissslave_l73 = '1' then
            timeout_cnt <= (timeout_cnt + pkg_unsigned("000000000001"));
          end if;
        end if;
      end if;
      calc_enable_i <= ((data_enable or nEnW_enable) and biss_sck_rising_edge);
      if reset_i = '1' then
        data_enable <= pkg_toStdLogic(false);
        nEnW_enable <= pkg_toStdLogic(false);
        posn_latched <= posn_i;
        data_cnt <= frame_bits;
        SM_DATA <= pkg_enum.STATE_SYNCH;
        sck_timeout_cnt <= c_MAX_TIMEOUT;
        health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
      else
        case SM_DATA is
          when pkg_enum.STATE_SYNCH =>
            if enable_i = '1' then
              if biss_sck_rising_edge = '1' then
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_ACK;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
              else
                if when_bissslave_l137 = '1' then
                  data_enable <= pkg_toStdLogic(false);
                  nEnW_enable <= pkg_toStdLogic(false);
                  data_cnt <= frame_bits;
                  SM_DATA <= pkg_enum.STATE_SYNCH;
                  sck_timeout_cnt <= c_MAX_TIMEOUT;
                else
                  data_enable <= pkg_toStdLogic(false);
                  nEnW_enable <= pkg_toStdLogic(false);
                  sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
                end if;
              end if;
            else
              data_enable <= pkg_toStdLogic(false);
              nEnW_enable <= pkg_toStdLogic(false);
              data_cnt <= frame_bits;
              SM_DATA <= pkg_enum.STATE_SYNCH;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
            end if;
          when pkg_enum.STATE_ACK =>
            if biss_sck_rising_edge = '1' then
              SM_DATA <= pkg_enum.STATE_START;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when pkg_enum.STATE_START =>
            if biss_sck_rising_edge = '1' then
              SM_DATA <= pkg_enum.STATE_ZERO;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95_1 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when pkg_enum.STATE_ZERO =>
            if biss_sck_rising_edge = '1' then
              data_enable <= pkg_toStdLogic(true);
              SM_DATA <= pkg_enum.STATE_DATA;
              posn_latched <= posn_i;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95_2 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when pkg_enum.STATE_DATA =>
            if biss_sck_rising_edge = '1' then
              data_cnt <= (data_cnt - pkg_unsigned("00000001"));
              if when_bissslave_l196 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(true);
                SM_DATA <= pkg_enum.STATE_nEnW;
              end if;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95_3 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when pkg_enum.STATE_nEnW =>
            if biss_sck_rising_edge = '1' then
              data_cnt <= (data_cnt - pkg_unsigned("00000001"));
              if when_bissslave_l209 = '1' then
                nEnW_enable <= pkg_toStdLogic(false);
                SM_DATA <= pkg_enum.STATE_CRC;
              end if;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95_4 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when pkg_enum.STATE_CRC =>
            if biss_sck_rising_edge = '1' then
              data_cnt <= (data_cnt - pkg_unsigned("00000001"));
              if when_bissslave_l221 = '1' then
                SM_DATA <= pkg_enum.STATE_STOP;
              end if;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95_5 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when pkg_enum.STATE_STOP =>
            if biss_sck_rising_edge = '1' then
              SM_DATA <= pkg_enum.STATE_TIMEOUT;
              sck_timeout_cnt <= c_MAX_TIMEOUT;
              health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            else
              if when_bissslave_l95_6 = '1' then
                data_enable <= pkg_toStdLogic(false);
                nEnW_enable <= pkg_toStdLogic(false);
                data_cnt <= frame_bits;
                SM_DATA <= pkg_enum.STATE_SYNCH;
                sck_timeout_cnt <= c_MAX_TIMEOUT;
                health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000001");
              else
                sck_timeout_cnt <= (sck_timeout_cnt - pkg_unsigned("0000000000001"));
              end if;
            end if;
          when others =>
            sck_timeout_cnt <= c_MAX_TIMEOUT;
            health_biss_slave <= pkg_stdLogicVector("00000000000000000000000000000000");
            if when_bissslave_l241 = '1' then
              SM_DATA <= pkg_enum.STATE_SYNCH;
            end if;
        end case;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity endat_slave is
  port(
    reset_i : in std_logic;
    BITS : in std_logic_vector(5 downto 0);
    GENERATOR_ERROR : in std_logic;
    health_o : out std_logic_vector(31 downto 0);
    posn_i : in std_logic_vector(31 downto 0);
    endat_sck_i : in std_logic;
    endat_dat_i : in std_logic;
    endat_dat_o : out std_logic;
    endat_dat_oe_o : out std_logic;
    clk_i : in std_logic
  );

end endat_slave;

architecture arch of endat_slave is
  signal endat_crc_inst_reset_i : std_logic;
  signal endat_crc_inst_crc_o : std_logic_vector(4 downto 0);

  signal MODE_COMMAND : std_logic_vector(5 downto 0);
  signal HEALTH_OK : std_logic_vector(31 downto 0);
  signal HEALTH_TIMEOUT : std_logic_vector(31 downto 0);
  signal state : endat_slave_state_t;
  signal sck_q : std_logic;
  signal sck_qq : std_logic;
  signal dat_q : std_logic;
  signal sck_fall : std_logic;
  signal sck_rise : std_logic;
  signal fall_cnt : unsigned(31 downto 0);
  signal period : unsigned(31 downto 0);
  signal period_valid : std_logic;
  signal clock_stopped : std_logic;
  signal recovery_cnt : unsigned(10 downto 0);
  signal bits_lat : unsigned(5 downto 0);
  signal posn_lat : std_logic_vector(31 downto 0);
  signal bit_cnt : unsigned(7 downto 0);
  signal mode_sr : std_logic_vector(5 downto 0);
  signal f1 : std_logic;
  signal dat : std_logic;
  signal dat_oe : std_logic;
  signal crc_reset : std_logic;
  signal crc_bit : std_logic;
  signal crc_strb : std_logic;
  signal crc_calc : std_logic_vector(4 downto 0);
  signal when_endatslave_l106 : std_logic;
  signal when_endatslave_l108 : std_logic;
  signal next_mode_sr : std_logic_vector(5 downto 0);
  signal when_endatslave_l140 : std_logic;
  signal when_endatslave_l166 : std_logic;
  signal when_endatslave_l168 : std_logic;
  signal when_endatslave_l198 : std_logic;
  signal when_endatslave_l219 : std_logic;
  signal when_endatslave_l229 : std_logic;
  signal when_endatslave_l241 : std_logic;
  signal when_endatslave_l257 : std_logic;
  signal when_endatslave_l267 : std_logic;
begin
  endat_crc_inst : entity work.endat_crc
    port map ( 
      reset_i => endat_crc_inst_reset_i,
      bitval_i => crc_bit,
      bitstrb_i => crc_strb,
      crc_o => endat_crc_inst_crc_o,
      clk_i => clk_i 
    );
  MODE_COMMAND <= pkg_stdLogicVector("000111");
  HEALTH_OK <= pkg_stdLogicVector("00000000000000000000000000000000");
  HEALTH_TIMEOUT <= pkg_stdLogicVector("00000000000000000000000000000010");
  endat_dat_o <= dat;
  endat_dat_oe_o <= dat_oe;
  f1 <= pkg_mux(GENERATOR_ERROR,pkg_toStdLogic(false),pkg_toStdLogic(true));
  sck_fall <= (sck_qq and (not sck_q));
  sck_rise <= (sck_q and (not sck_qq));
  when_endatslave_l106 <= (reset_i or sck_fall);
  when_endatslave_l108 <= (not pkg_toStdLogic(std_logic_vector(fall_cnt) = pkg_stdLogicVector("11111111111111111111111111111111")));
  clock_stopped <= (period_valid and pkg_toStdLogic(period <= pkg_resize(pkg_extract(fall_cnt,31,1),32)));
  next_mode_sr <= pkg_cat(pkg_extract(mode_sr,4,0),pkg_toStdLogicVector(dat_q));
  when_endatslave_l140 <= (sck_fall and pkg_toStdLogic(BITS /= pkg_stdLogicVector("000000")));
  when_endatslave_l166 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000101"));
  when_endatslave_l168 <= pkg_toStdLogic(next_mode_sr = MODE_COMMAND);
  when_endatslave_l198 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000001"));
  when_endatslave_l219 <= pkg_toStdLogic(bit_cnt < pkg_unsigned("00100000"));
  when_endatslave_l229 <= pkg_toStdLogic(bit_cnt = pkg_resize((bits_lat - pkg_unsigned("000001")),8));
  when_endatslave_l241 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000101"));
  when_endatslave_l257 <= pkg_toStdLogic(recovery_cnt = pkg_unsigned("10011100001"));
  when_endatslave_l267 <= (((clock_stopped and pkg_toStdLogic(state /= pkg_enum.STATE_IDLE)) and pkg_toStdLogic(state /= pkg_enum.STATE_SKIP)) and pkg_toStdLogic(state /= pkg_enum.STATE_RECOVERY));
  endat_crc_inst_reset_i <= (reset_i or crc_reset);
  crc_calc <= endat_crc_inst_crc_o;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      sck_q <= endat_sck_i;
      sck_qq <= sck_q;
      dat_q <= endat_dat_i;
      if when_endatslave_l106 = '1' then
        fall_cnt <= pkg_unsigned("00000000000000000000000000000001");
      else
        if when_endatslave_l108 = '1' then
          fall_cnt <= (fall_cnt + pkg_unsigned("00000000000000000000000000000001"));
        end if;
      end if;
      if reset_i = '1' then
        state <= pkg_enum.STATE_IDLE;
        period_valid <= pkg_toStdLogic(false);
        crc_reset <= pkg_toStdLogic(false);
        crc_strb <= pkg_toStdLogic(false);
        dat <= pkg_toStdLogic(false);
        dat_oe <= pkg_toStdLogic(false);
        health_o <= HEALTH_TIMEOUT;
      else
        crc_reset <= pkg_toStdLogic(false);
        crc_strb <= pkg_toStdLogic(false);
        case state is
          when pkg_enum.STATE_IDLE =>
            dat <= pkg_toStdLogic(false);
            dat_oe <= pkg_toStdLogic(BITS /= pkg_stdLogicVector("000000"));
            if when_endatslave_l140 = '1' then
              dat_oe <= pkg_toStdLogic(false);
              period_valid <= pkg_toStdLogic(false);
              crc_reset <= pkg_toStdLogic(true);
              bit_cnt <= pkg_unsigned("00000000");
              bits_lat <= unsigned(BITS);
              posn_lat <= posn_i;
              state <= pkg_enum.STATE_LATCH;
            end if;
          when pkg_enum.STATE_LATCH =>
            if sck_fall = '1' then
              period <= fall_cnt;
              period_valid <= pkg_toStdLogic(true);
              state <= pkg_enum.STATE_MODE;
            end if;
          when pkg_enum.STATE_MODE =>
            if sck_fall = '1' then
              period <= fall_cnt;
              mode_sr <= next_mode_sr;
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatslave_l166 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                if when_endatslave_l168 = '1' then
                  state <= pkg_enum.STATE_TURNAROUND;
                else
                  state <= pkg_enum.STATE_SKIP;
                end if;
              end if;
            end if;
          when pkg_enum.STATE_SKIP =>
            if clock_stopped = '1' then
              state <= pkg_enum.STATE_IDLE;
            end if;
          when pkg_enum.STATE_TURNAROUND =>
            if sck_rise = '1' then
              dat <= pkg_toStdLogic(false);
              dat_oe <= pkg_toStdLogic(true);
              state <= pkg_enum.STATE_TCAL;
            end if;
          when pkg_enum.STATE_TCAL =>
            if sck_rise = '1' then
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatslave_l198 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                dat <= pkg_toStdLogic(true);
                state <= pkg_enum.STATE_ERRBIT;
              end if;
            end if;
          when pkg_enum.STATE_ERRBIT =>
            if sck_rise = '1' then
              dat <= f1;
              crc_bit <= f1;
              crc_strb <= pkg_toStdLogic(true);
              state <= pkg_enum.STATE_POSN;
            end if;
          when pkg_enum.STATE_POSN =>
            if sck_rise = '1' then
              if when_endatslave_l219 = '1' then
                dat <= pkg_extract(posn_lat,to_integer(pkg_extract(bit_cnt,4,0)));
                crc_bit <= pkg_extract(posn_lat,to_integer(pkg_extract(bit_cnt,4,0)));
              else
                dat <= pkg_toStdLogic(false);
                crc_bit <= pkg_toStdLogic(false);
              end if;
              crc_strb <= pkg_toStdLogic(true);
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatslave_l229 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                state <= pkg_enum.STATE_CRC;
              end if;
            end if;
          when pkg_enum.STATE_CRC =>
            if sck_rise = '1' then
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatslave_l241 = '1' then
                dat <= pkg_toStdLogic(true);
                recovery_cnt <= pkg_unsigned("00000000000");
                health_o <= HEALTH_OK;
                state <= pkg_enum.STATE_RECOVERY;
              else
                dat <= pkg_extract(crc_calc,to_integer((pkg_unsigned("100") - pkg_extract(bit_cnt,2,0))));
              end if;
            end if;
          when others =>
            recovery_cnt <= (recovery_cnt + pkg_unsigned("00000000001"));
            if when_endatslave_l257 = '1' then
              dat <= pkg_toStdLogic(false);
              state <= pkg_enum.STATE_IDLE;
            end if;
        end case;
        if when_endatslave_l267 = '1' then
          dat <= pkg_toStdLogic(false);
          dat_oe <= pkg_toStdLogic(true);
          health_o <= HEALTH_TIMEOUT;
          state <= pkg_enum.STATE_IDLE;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity qdec is
  port(
    LINKUP_INCR : in std_logic_vector(31 downto 0);
    a_i : in std_logic;
    b_i : in std_logic;
    z_i : in std_logic;
    RST_ON_Z : in std_logic_vector(31 downto 0);
    SETP : in std_logic_vector(31 downto 0);
    SETP_WSTB : in std_logic;
    HOMED : out std_logic_vector(31 downto 0);
    out_o : out std_logic_vector(31 downto 0);
    clk_i : in std_logic
  );

end qdec;

architecture arch of qdec is
  signal qdecoder_inst_quad_reset_o : std_logic;
  signal qdecoder_inst_quad_trans_o : std_logic;
  signal qdecoder_inst_quad_dir_o : std_logic;

  signal quad_count : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal homed_1 : std_logic;
  signal when_qdec_l40 : std_logic;
  signal when_qdec_l54 : std_logic;
  signal when_qdec_l42 : std_logic;
begin
  qdecoder_inst : entity work.qdecoder
    port map ( 
      reset => pkg_toStdLogic(false),
      a_i => a_i,
      b_i => b_i,
      quad_reset_o => qdecoder_inst_quad_reset_o,
      quad_trans_o => qdecoder_inst_quad_trans_o,
      quad_dir_o => qdecoder_inst_quad_dir_o,
      clk_i => clk_i 
    );
  when_qdec_l40 <= (not pkg_extract(LINKUP_INCR,0));
  when_qdec_l54 <= (not qdecoder_inst_quad_dir_o);
  when_qdec_l42 <= (pkg_extract(RST_ON_Z,0) and z_i);
  process(homed_1)
  begin
    HOMED(31 downto 1) <= pkg_stdLogicVector("0000000000000000000000000000000");
    HOMED(0) <= homed_1;
  end process;

  out_o <= quad_count;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if when_qdec_l40 = '0' then
        if when_qdec_l42 = '1' then
          quad_count <= pkg_stdLogicVector("00000000000000000000000000000000");
        else
          if SETP_WSTB = '1' then
            quad_count <= SETP;
          else
            if qdecoder_inst_quad_trans_o = '1' then
              if qdecoder_inst_quad_reset_o = '1' then
                quad_count <= pkg_stdLogicVector("00000000000000000000000000000000");
              else
                if when_qdec_l54 = '1' then
                  quad_count <= std_logic_vector((unsigned(quad_count) + pkg_unsigned("00000000000000000000000000000001")));
                else
                  quad_count <= std_logic_vector((unsigned(quad_count) - pkg_unsigned("00000000000000000000000000000001")));
                end if;
              end if;
            end if;
          end if;
        end if;
      end if;
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if when_qdec_l40 = '1' then
        homed_1 <= pkg_toStdLogic(false);
      else
        if when_qdec_l42 = '1' then
          homed_1 <= pkg_toStdLogic(true);
        else
          if SETP_WSTB = '1' then
            homed_1 <= pkg_toStdLogic(true);
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity ssi_master is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    BITS : in std_logic_vector(7 downto 0);
    CLK_PERIOD : in std_logic_vector(31 downto 0);
    FRAME_PERIOD : in std_logic_vector(31 downto 0);
    ssi_sck_o : out std_logic;
    ssi_dat_i : in std_logic;
    posn_o : out std_logic_vector(31 downto 0);
    posn_valid_o : out std_logic;
    ssi_frame_o : out std_logic;
    clk_i : in std_logic
  );

end ssi_master;

architecture arch of ssi_master is
  signal frame_presc_pulse_o : std_logic;
  signal clock_train_inst_clock_pulse_o : std_logic;
  signal clock_train_inst_active_o : std_logic;
  signal clock_train_inst_busy_o : std_logic;
  signal shifter_in_inst_data_o : std_logic_vector(31 downto 0);
  signal shifter_in_inst_data_valid_o : std_logic;

  signal serial_clock_prev : std_logic;
  signal shift_enable_prev : std_logic;
  signal ssi_frame : std_logic;
  signal shift_clock : std_logic;
  signal when_ssimaster_l76 : std_logic;
  signal when_ssimaster_l79 : std_logic;
  signal intBITS : unsigned(7 downto 0);
  signal sign_bit : std_logic;
  signal posn : std_logic_vector(31 downto 0);
  signal when_ssimaster_l100 : std_logic;
  signal when_ssimaster_l102 : std_logic;
  signal when_ssimaster_l100_1 : std_logic;
  signal when_ssimaster_l102_1 : std_logic;
  signal when_ssimaster_l100_2 : std_logic;
  signal when_ssimaster_l102_2 : std_logic;
  signal when_ssimaster_l100_3 : std_logic;
  signal when_ssimaster_l102_3 : std_logic;
  signal when_ssimaster_l100_4 : std_logic;
  signal when_ssimaster_l102_4 : std_logic;
  signal when_ssimaster_l100_5 : std_logic;
  signal when_ssimaster_l102_5 : std_logic;
  signal when_ssimaster_l100_6 : std_logic;
  signal when_ssimaster_l102_6 : std_logic;
  signal when_ssimaster_l100_7 : std_logic;
  signal when_ssimaster_l102_7 : std_logic;
  signal when_ssimaster_l100_8 : std_logic;
  signal when_ssimaster_l102_8 : std_logic;
  signal when_ssimaster_l100_9 : std_logic;
  signal when_ssimaster_l102_9 : std_logic;
  signal when_ssimaster_l100_10 : std_logic;
  signal when_ssimaster_l102_10 : std_logic;
  signal when_ssimaster_l100_11 : std_logic;
  signal when_ssimaster_l102_11 : std_logic;
  signal when_ssimaster_l100_12 : std_logic;
  signal when_ssimaster_l102_12 : std_logic;
  signal when_ssimaster_l100_13 : std_logic;
  signal when_ssimaster_l102_13 : std_logic;
  signal when_ssimaster_l100_14 : std_logic;
  signal when_ssimaster_l102_14 : std_logic;
  signal when_ssimaster_l100_15 : std_logic;
  signal when_ssimaster_l102_15 : std_logic;
  signal when_ssimaster_l100_16 : std_logic;
  signal when_ssimaster_l102_16 : std_logic;
  signal when_ssimaster_l100_17 : std_logic;
  signal when_ssimaster_l102_17 : std_logic;
  signal when_ssimaster_l100_18 : std_logic;
  signal when_ssimaster_l102_18 : std_logic;
  signal when_ssimaster_l100_19 : std_logic;
  signal when_ssimaster_l102_19 : std_logic;
  signal when_ssimaster_l100_20 : std_logic;
  signal when_ssimaster_l102_20 : std_logic;
  signal when_ssimaster_l100_21 : std_logic;
  signal when_ssimaster_l102_21 : std_logic;
  signal when_ssimaster_l100_22 : std_logic;
  signal when_ssimaster_l102_22 : std_logic;
  signal when_ssimaster_l100_23 : std_logic;
  signal when_ssimaster_l102_23 : std_logic;
  signal when_ssimaster_l100_24 : std_logic;
  signal when_ssimaster_l102_24 : std_logic;
  signal when_ssimaster_l100_25 : std_logic;
  signal when_ssimaster_l102_25 : std_logic;
  signal when_ssimaster_l100_26 : std_logic;
  signal when_ssimaster_l102_26 : std_logic;
  signal when_ssimaster_l100_27 : std_logic;
  signal when_ssimaster_l102_27 : std_logic;
  signal when_ssimaster_l100_28 : std_logic;
  signal when_ssimaster_l102_28 : std_logic;
  signal when_ssimaster_l100_29 : std_logic;
  signal when_ssimaster_l102_29 : std_logic;
  signal when_ssimaster_l100_30 : std_logic;
  signal when_ssimaster_l102_30 : std_logic;
  signal when_ssimaster_l100_31 : std_logic;
  signal when_ssimaster_l102_31 : std_logic;
begin
  frame_presc : entity work.prescaler
    port map ( 
      reset_i => reset_i,
      PERIOD => FRAME_PERIOD,
      pulse_o => frame_presc_pulse_o,
      clk_i => clk_i 
    );
  clock_train_inst : entity work.ssi_clock_gen
    port map ( 
      reset_i => reset_i,
      N => BITS,
      CLK_PERIOD => CLK_PERIOD,
      start_i => frame_presc_pulse_o,
      clock_pulse_o => clock_train_inst_clock_pulse_o,
      active_o => clock_train_inst_active_o,
      busy_o => clock_train_inst_busy_o,
      clk_i => clk_i 
    );
  shifter_in_inst : entity work.shifter_in
    port map ( 
      reset_i => reset_i,
      ENCODING => ENCODING,
      enable_i => clock_train_inst_active_o,
      clock_i => shift_clock,
      data_i => ssi_dat_i,
      data_o => shifter_in_inst_data_o,
      data_valid_o => shifter_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  ssi_frame_o <= ssi_frame;
  ssi_sck_o <= clock_train_inst_clock_pulse_o;
  shift_clock <= ((not clock_train_inst_clock_pulse_o) and serial_clock_prev);
  when_ssimaster_l76 <= (shift_clock and (not ssi_frame));
  when_ssimaster_l79 <= ((not clock_train_inst_active_o) and shift_enable_prev);
  posn_valid_o <= shifter_in_inst_data_valid_o;
  intBITS <= unsigned(BITS);
  sign_bit <= pkg_extract(shifter_in_inst_data_o,to_integer(pkg_resize((intBITS - pkg_unsigned("00000001")),5)));
  when_ssimaster_l100 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102 <= pkg_toStdLogic(pkg_unsigned("00000000") < intBITS);
  when_ssimaster_l100_1 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_1 <= pkg_toStdLogic(pkg_unsigned("00000001") < intBITS);
  when_ssimaster_l100_2 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_2 <= pkg_toStdLogic(pkg_unsigned("00000010") < intBITS);
  when_ssimaster_l100_3 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_3 <= pkg_toStdLogic(pkg_unsigned("00000011") < intBITS);
  when_ssimaster_l100_4 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_4 <= pkg_toStdLogic(pkg_unsigned("00000100") < intBITS);
  when_ssimaster_l100_5 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_5 <= pkg_toStdLogic(pkg_unsigned("00000101") < intBITS);
  when_ssimaster_l100_6 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_6 <= pkg_toStdLogic(pkg_unsigned("00000110") < intBITS);
  when_ssimaster_l100_7 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_7 <= pkg_toStdLogic(pkg_unsigned("00000111") < intBITS);
  when_ssimaster_l100_8 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_8 <= pkg_toStdLogic(pkg_unsigned("00001000") < intBITS);
  when_ssimaster_l100_9 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_9 <= pkg_toStdLogic(pkg_unsigned("00001001") < intBITS);
  when_ssimaster_l100_10 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_10 <= pkg_toStdLogic(pkg_unsigned("00001010") < intBITS);
  when_ssimaster_l100_11 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_11 <= pkg_toStdLogic(pkg_unsigned("00001011") < intBITS);
  when_ssimaster_l100_12 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_12 <= pkg_toStdLogic(pkg_unsigned("00001100") < intBITS);
  when_ssimaster_l100_13 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_13 <= pkg_toStdLogic(pkg_unsigned("00001101") < intBITS);
  when_ssimaster_l100_14 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_14 <= pkg_toStdLogic(pkg_unsigned("00001110") < intBITS);
  when_ssimaster_l100_15 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_15 <= pkg_toStdLogic(pkg_unsigned("00001111") < intBITS);
  when_ssimaster_l100_16 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_16 <= pkg_toStdLogic(pkg_unsigned("00010000") < intBITS);
  when_ssimaster_l100_17 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_17 <= pkg_toStdLogic(pkg_unsigned("00010001") < intBITS);
  when_ssimaster_l100_18 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_18 <= pkg_toStdLogic(pkg_unsigned("00010010") < intBITS);
  when_ssimaster_l100_19 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_19 <= pkg_toStdLogic(pkg_unsigned("00010011") < intBITS);
  when_ssimaster_l100_20 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_20 <= pkg_toStdLogic(pkg_unsigned("00010100") < intBITS);
  when_ssimaster_l100_21 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_21 <= pkg_toStdLogic(pkg_unsigned("00010101") < intBITS);
  when_ssimaster_l100_22 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_22 <= pkg_toStdLogic(pkg_unsigned("00010110") < intBITS);
  when_ssimaster_l100_23 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_23 <= pkg_toStdLogic(pkg_unsigned("00010111") < intBITS);
  when_ssimaster_l100_24 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_24 <= pkg_toStdLogic(pkg_unsigned("00011000") < intBITS);
  when_ssimaster_l100_25 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_25 <= pkg_toStdLogic(pkg_unsigned("00011001") < intBITS);
  when_ssimaster_l100_26 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_26 <= pkg_toStdLogic(pkg_unsigned("00011010") < intBITS);
  when_ssimaster_l100_27 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_27 <= pkg_toStdLogic(pkg_unsigned("00011011") < intBITS);
  when_ssimaster_l100_28 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_28 <= pkg_toStdLogic(pkg_unsigned("00011100") < intBITS);
  when_ssimaster_l100_29 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_29 <= pkg_toStdLogic(pkg_unsigned("00011101") < intBITS);
  when_ssimaster_l100_30 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_30 <= pkg_toStdLogic(pkg_unsigned("00011110") < intBITS);
  when_ssimaster_l100_31 <= pkg_toStdLogic(intBITS = pkg_unsigned("00000000"));
  when_ssimaster_l102_31 <= pkg_toStdLogic(pkg_unsigned("00011111") < intBITS);
  posn_o <= posn;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        serial_clock_prev <= pkg_toStdLogic(false);
        shift_enable_prev <= pkg_toStdLogic(false);
        ssi_frame <= pkg_toStdLogic(false);
      else
        serial_clock_prev <= clock_train_inst_clock_pulse_o;
        shift_enable_prev <= clock_train_inst_active_o;
        if when_ssimaster_l76 = '1' then
          ssi_frame <= pkg_toStdLogic(true);
        else
          if when_ssimaster_l79 = '1' then
            ssi_frame <= pkg_toStdLogic(false);
          end if;
        end if;
      end if;
      if when_ssimaster_l100 = '1' then
        posn(0) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102 = '1' then
          posn(0) <= pkg_extract(shifter_in_inst_data_o,0);
        else
          posn(0) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_1 = '1' then
        posn(1) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_1 = '1' then
          posn(1) <= pkg_extract(shifter_in_inst_data_o,1);
        else
          posn(1) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_2 = '1' then
        posn(2) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_2 = '1' then
          posn(2) <= pkg_extract(shifter_in_inst_data_o,2);
        else
          posn(2) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_3 = '1' then
        posn(3) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_3 = '1' then
          posn(3) <= pkg_extract(shifter_in_inst_data_o,3);
        else
          posn(3) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_4 = '1' then
        posn(4) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_4 = '1' then
          posn(4) <= pkg_extract(shifter_in_inst_data_o,4);
        else
          posn(4) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_5 = '1' then
        posn(5) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_5 = '1' then
          posn(5) <= pkg_extract(shifter_in_inst_data_o,5);
        else
          posn(5) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_6 = '1' then
        posn(6) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_6 = '1' then
          posn(6) <= pkg_extract(shifter_in_inst_data_o,6);
        else
          posn(6) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_7 = '1' then
        posn(7) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_7 = '1' then
          posn(7) <= pkg_extract(shifter_in_inst_data_o,7);
        else
          posn(7) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_8 = '1' then
        posn(8) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_8 = '1' then
          posn(8) <= pkg_extract(shifter_in_inst_data_o,8);
        else
          posn(8) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_9 = '1' then
        posn(9) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_9 = '1' then
          posn(9) <= pkg_extract(shifter_in_inst_data_o,9);
        else
          posn(9) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_10 = '1' then
        posn(10) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_10 = '1' then
          posn(10) <= pkg_extract(shifter_in_inst_data_o,10);
        else
          posn(10) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_11 = '1' then
        posn(11) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_11 = '1' then
          posn(11) <= pkg_extract(shifter_in_inst_data_o,11);
        else
          posn(11) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_12 = '1' then
        posn(12) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_12 = '1' then
          posn(12) <= pkg_extract(shifter_in_inst_data_o,12);
        else
          posn(12) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_13 = '1' then
        posn(13) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_13 = '1' then
          posn(13) <= pkg_extract(shifter_in_inst_data_o,13);
        else
          posn(13) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_14 = '1' then
        posn(14) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_14 = '1' then
          posn(14) <= pkg_extract(shifter_in_inst_data_o,14);
        else
          posn(14) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_15 = '1' then
        posn(15) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_15 = '1' then
          posn(15) <= pkg_extract(shifter_in_inst_data_o,15);
        else
          posn(15) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_16 = '1' then
        posn(16) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_16 = '1' then
          posn(16) <= pkg_extract(shifter_in_inst_data_o,16);
        else
          posn(16) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_17 = '1' then
        posn(17) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_17 = '1' then
          posn(17) <= pkg_extract(shifter_in_inst_data_o,17);
        else
          posn(17) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_18 = '1' then
        posn(18) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_18 = '1' then
          posn(18) <= pkg_extract(shifter_in_inst_data_o,18);
        else
          posn(18) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_19 = '1' then
        posn(19) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_19 = '1' then
          posn(19) <= pkg_extract(shifter_in_inst_data_o,19);
        else
          posn(19) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_20 = '1' then
        posn(20) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_20 = '1' then
          posn(20) <= pkg_extract(shifter_in_inst_data_o,20);
        else
          posn(20) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_21 = '1' then
        posn(21) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_21 = '1' then
          posn(21) <= pkg_extract(shifter_in_inst_data_o,21);
        else
          posn(21) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_22 = '1' then
        posn(22) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_22 = '1' then
          posn(22) <= pkg_extract(shifter_in_inst_data_o,22);
        else
          posn(22) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_23 = '1' then
        posn(23) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_23 = '1' then
          posn(23) <= pkg_extract(shifter_in_inst_data_o,23);
        else
          posn(23) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_24 = '1' then
        posn(24) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_24 = '1' then
          posn(24) <= pkg_extract(shifter_in_inst_data_o,24);
        else
          posn(24) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_25 = '1' then
        posn(25) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_25 = '1' then
          posn(25) <= pkg_extract(shifter_in_inst_data_o,25);
        else
          posn(25) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_26 = '1' then
        posn(26) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_26 = '1' then
          posn(26) <= pkg_extract(shifter_in_inst_data_o,26);
        else
          posn(26) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_27 = '1' then
        posn(27) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_27 = '1' then
          posn(27) <= pkg_extract(shifter_in_inst_data_o,27);
        else
          posn(27) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_28 = '1' then
        posn(28) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_28 = '1' then
          posn(28) <= pkg_extract(shifter_in_inst_data_o,28);
        else
          posn(28) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_29 = '1' then
        posn(29) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_29 = '1' then
          posn(29) <= pkg_extract(shifter_in_inst_data_o,29);
        else
          posn(29) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_30 = '1' then
        posn(30) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_30 = '1' then
          posn(30) <= pkg_extract(shifter_in_inst_data_o,30);
        else
          posn(30) <= sign_bit;
        end if;
      end if;
      if when_ssimaster_l100_31 = '1' then
        posn(31) <= pkg_toStdLogic(false);
      else
        if when_ssimaster_l102_31 = '1' then
          posn(31) <= pkg_extract(shifter_in_inst_data_o,31);
        else
          posn(31) <= sign_bit;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity ssi_sniffer is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    BITS : in std_logic_vector(7 downto 0);
    error_o : out std_logic;
    ssi_sck_i : in std_logic;
    ssi_dat_i : in std_logic;
    posn_o : out std_logic_vector(31 downto 0);
    ssi_frame_o : out std_logic;
    clk_i : in std_logic
  );

end ssi_sniffer;

architecture arch of ssi_sniffer is
  signal link_detect_inst_link_up_o : std_logic;
  signal shifter_in_inst_data_o : std_logic_vector(31 downto 0);
  signal shifter_in_inst_data_valid_o : std_logic;

  signal uBITS : unsigned(7 downto 0);
  signal ssi_frame : std_logic;
  signal shift_counter : unsigned(7 downto 0);
  signal shift_enabled : std_logic;
  signal serial_clock_prev : std_logic;
  signal serial_clock_fall : std_logic;
  signal serial_clock_rise : std_logic;
  signal reset : std_logic;
  signal when_ssisniffer_l70 : std_logic;
  signal when_ssisniffer_l72 : std_logic;
  signal when_ssisniffer_l85 : std_logic;
  signal when_ssisniffer_l87 : std_logic;
  signal sign_bit : std_logic;
  signal posn : std_logic_vector(31 downto 0);
  signal when_ssisniffer_l109 : std_logic;
  signal when_ssisniffer_l109_1 : std_logic;
  signal when_ssisniffer_l109_2 : std_logic;
  signal when_ssisniffer_l109_3 : std_logic;
  signal when_ssisniffer_l109_4 : std_logic;
  signal when_ssisniffer_l109_5 : std_logic;
  signal when_ssisniffer_l109_6 : std_logic;
  signal when_ssisniffer_l109_7 : std_logic;
  signal when_ssisniffer_l109_8 : std_logic;
  signal when_ssisniffer_l109_9 : std_logic;
  signal when_ssisniffer_l109_10 : std_logic;
  signal when_ssisniffer_l109_11 : std_logic;
  signal when_ssisniffer_l109_12 : std_logic;
  signal when_ssisniffer_l109_13 : std_logic;
  signal when_ssisniffer_l109_14 : std_logic;
  signal when_ssisniffer_l109_15 : std_logic;
  signal when_ssisniffer_l109_16 : std_logic;
  signal when_ssisniffer_l109_17 : std_logic;
  signal when_ssisniffer_l109_18 : std_logic;
  signal when_ssisniffer_l109_19 : std_logic;
  signal when_ssisniffer_l109_20 : std_logic;
  signal when_ssisniffer_l109_21 : std_logic;
  signal when_ssisniffer_l109_22 : std_logic;
  signal when_ssisniffer_l109_23 : std_logic;
  signal when_ssisniffer_l109_24 : std_logic;
  signal when_ssisniffer_l109_25 : std_logic;
  signal when_ssisniffer_l109_26 : std_logic;
  signal when_ssisniffer_l109_27 : std_logic;
  signal when_ssisniffer_l109_28 : std_logic;
  signal when_ssisniffer_l109_29 : std_logic;
  signal when_ssisniffer_l109_30 : std_logic;
  signal when_ssisniffer_l109_31 : std_logic;
begin
  link_detect_inst : entity work.serial_link_detect
    port map ( 
      reset_i => reset_i,
      clock_i => ssi_sck_i,
      active_i => ssi_frame,
      link_up_o => link_detect_inst_link_up_o,
      clk_i => clk_i 
    );
  shifter_in_inst : entity work.shifter_in
    port map ( 
      reset_i => reset,
      ENCODING => ENCODING,
      enable_i => shift_enabled,
      clock_i => serial_clock_fall,
      data_i => ssi_dat_i,
      data_o => shifter_in_inst_data_o,
      data_valid_o => shifter_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  error_o <= pkg_toStdLogic(false);
  uBITS <= unsigned(BITS);
  ssi_frame_o <= ssi_frame;
  serial_clock_fall <= ((not ssi_sck_i) and serial_clock_prev);
  serial_clock_rise <= (ssi_sck_i and (not serial_clock_prev));
  reset <= (reset_i or (not link_detect_inst_link_up_o));
  when_ssisniffer_l70 <= (serial_clock_fall and (not ssi_frame));
  when_ssisniffer_l72 <= (serial_clock_rise and pkg_toStdLogic(shift_counter = uBITS));
  when_ssisniffer_l85 <= (serial_clock_rise and pkg_toStdLogic(shift_counter = pkg_unsigned("00000000")));
  when_ssisniffer_l87 <= (serial_clock_rise and pkg_toStdLogic(shift_counter = uBITS));
  sign_bit <= pkg_extract(shifter_in_inst_data_o,to_integer(pkg_resize((uBITS - pkg_unsigned("00000001")),5)));
  when_ssisniffer_l109 <= pkg_toStdLogic(pkg_unsigned("00000000") < uBITS);
  when_ssisniffer_l109_1 <= pkg_toStdLogic(pkg_unsigned("00000001") < uBITS);
  when_ssisniffer_l109_2 <= pkg_toStdLogic(pkg_unsigned("00000010") < uBITS);
  when_ssisniffer_l109_3 <= pkg_toStdLogic(pkg_unsigned("00000011") < uBITS);
  when_ssisniffer_l109_4 <= pkg_toStdLogic(pkg_unsigned("00000100") < uBITS);
  when_ssisniffer_l109_5 <= pkg_toStdLogic(pkg_unsigned("00000101") < uBITS);
  when_ssisniffer_l109_6 <= pkg_toStdLogic(pkg_unsigned("00000110") < uBITS);
  when_ssisniffer_l109_7 <= pkg_toStdLogic(pkg_unsigned("00000111") < uBITS);
  when_ssisniffer_l109_8 <= pkg_toStdLogic(pkg_unsigned("00001000") < uBITS);
  when_ssisniffer_l109_9 <= pkg_toStdLogic(pkg_unsigned("00001001") < uBITS);
  when_ssisniffer_l109_10 <= pkg_toStdLogic(pkg_unsigned("00001010") < uBITS);
  when_ssisniffer_l109_11 <= pkg_toStdLogic(pkg_unsigned("00001011") < uBITS);
  when_ssisniffer_l109_12 <= pkg_toStdLogic(pkg_unsigned("00001100") < uBITS);
  when_ssisniffer_l109_13 <= pkg_toStdLogic(pkg_unsigned("00001101") < uBITS);
  when_ssisniffer_l109_14 <= pkg_toStdLogic(pkg_unsigned("00001110") < uBITS);
  when_ssisniffer_l109_15 <= pkg_toStdLogic(pkg_unsigned("00001111") < uBITS);
  when_ssisniffer_l109_16 <= pkg_toStdLogic(pkg_unsigned("00010000") < uBITS);
  when_ssisniffer_l109_17 <= pkg_toStdLogic(pkg_unsigned("00010001") < uBITS);
  when_ssisniffer_l109_18 <= pkg_toStdLogic(pkg_unsigned("00010010") < uBITS);
  when_ssisniffer_l109_19 <= pkg_toStdLogic(pkg_unsigned("00010011") < uBITS);
  when_ssisniffer_l109_20 <= pkg_toStdLogic(pkg_unsigned("00010100") < uBITS);
  when_ssisniffer_l109_21 <= pkg_toStdLogic(pkg_unsigned("00010101") < uBITS);
  when_ssisniffer_l109_22 <= pkg_toStdLogic(pkg_unsigned("00010110") < uBITS);
  when_ssisniffer_l109_23 <= pkg_toStdLogic(pkg_unsigned("00010111") < uBITS);
  when_ssisniffer_l109_24 <= pkg_toStdLogic(pkg_unsigned("00011000") < uBITS);
  when_ssisniffer_l109_25 <= pkg_toStdLogic(pkg_unsigned("00011001") < uBITS);
  when_ssisniffer_l109_26 <= pkg_toStdLogic(pkg_unsigned("00011010") < uBITS);
  when_ssisniffer_l109_27 <= pkg_toStdLogic(pkg_unsigned("00011011") < uBITS);
  when_ssisniffer_l109_28 <= pkg_toStdLogic(pkg_unsigned("00011100") < uBITS);
  when_ssisniffer_l109_29 <= pkg_toStdLogic(pkg_unsigned("00011101") < uBITS);
  when_ssisniffer_l109_30 <= pkg_toStdLogic(pkg_unsigned("00011110") < uBITS);
  when_ssisniffer_l109_31 <= pkg_toStdLogic(pkg_unsigned("00011111") < uBITS);
  posn_o <= posn;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      serial_clock_prev <= ssi_sck_i;
      if reset = '1' then
        shift_counter <= pkg_unsigned("00000000");
        ssi_frame <= pkg_toStdLogic(false);
        shift_enabled <= pkg_toStdLogic(false);
      else
        if when_ssisniffer_l70 = '1' then
          ssi_frame <= pkg_toStdLogic(true);
        else
          if when_ssisniffer_l72 = '1' then
            ssi_frame <= pkg_toStdLogic(false);
          end if;
        end if;
        if ssi_frame = '1' then
          if serial_clock_rise = '1' then
            shift_counter <= (shift_counter + pkg_unsigned("00000001"));
          end if;
        else
          shift_counter <= pkg_unsigned("00000000");
        end if;
        if when_ssisniffer_l85 = '1' then
          shift_enabled <= pkg_toStdLogic(true);
        else
          if when_ssisniffer_l87 = '1' then
            shift_enabled <= pkg_toStdLogic(false);
          end if;
        end if;
      end if;
      if shifter_in_inst_data_valid_o = '1' then
        if when_ssisniffer_l109 = '1' then
          posn(0) <= pkg_extract(shifter_in_inst_data_o,0);
        else
          posn(0) <= sign_bit;
        end if;
        if when_ssisniffer_l109_1 = '1' then
          posn(1) <= pkg_extract(shifter_in_inst_data_o,1);
        else
          posn(1) <= sign_bit;
        end if;
        if when_ssisniffer_l109_2 = '1' then
          posn(2) <= pkg_extract(shifter_in_inst_data_o,2);
        else
          posn(2) <= sign_bit;
        end if;
        if when_ssisniffer_l109_3 = '1' then
          posn(3) <= pkg_extract(shifter_in_inst_data_o,3);
        else
          posn(3) <= sign_bit;
        end if;
        if when_ssisniffer_l109_4 = '1' then
          posn(4) <= pkg_extract(shifter_in_inst_data_o,4);
        else
          posn(4) <= sign_bit;
        end if;
        if when_ssisniffer_l109_5 = '1' then
          posn(5) <= pkg_extract(shifter_in_inst_data_o,5);
        else
          posn(5) <= sign_bit;
        end if;
        if when_ssisniffer_l109_6 = '1' then
          posn(6) <= pkg_extract(shifter_in_inst_data_o,6);
        else
          posn(6) <= sign_bit;
        end if;
        if when_ssisniffer_l109_7 = '1' then
          posn(7) <= pkg_extract(shifter_in_inst_data_o,7);
        else
          posn(7) <= sign_bit;
        end if;
        if when_ssisniffer_l109_8 = '1' then
          posn(8) <= pkg_extract(shifter_in_inst_data_o,8);
        else
          posn(8) <= sign_bit;
        end if;
        if when_ssisniffer_l109_9 = '1' then
          posn(9) <= pkg_extract(shifter_in_inst_data_o,9);
        else
          posn(9) <= sign_bit;
        end if;
        if when_ssisniffer_l109_10 = '1' then
          posn(10) <= pkg_extract(shifter_in_inst_data_o,10);
        else
          posn(10) <= sign_bit;
        end if;
        if when_ssisniffer_l109_11 = '1' then
          posn(11) <= pkg_extract(shifter_in_inst_data_o,11);
        else
          posn(11) <= sign_bit;
        end if;
        if when_ssisniffer_l109_12 = '1' then
          posn(12) <= pkg_extract(shifter_in_inst_data_o,12);
        else
          posn(12) <= sign_bit;
        end if;
        if when_ssisniffer_l109_13 = '1' then
          posn(13) <= pkg_extract(shifter_in_inst_data_o,13);
        else
          posn(13) <= sign_bit;
        end if;
        if when_ssisniffer_l109_14 = '1' then
          posn(14) <= pkg_extract(shifter_in_inst_data_o,14);
        else
          posn(14) <= sign_bit;
        end if;
        if when_ssisniffer_l109_15 = '1' then
          posn(15) <= pkg_extract(shifter_in_inst_data_o,15);
        else
          posn(15) <= sign_bit;
        end if;
        if when_ssisniffer_l109_16 = '1' then
          posn(16) <= pkg_extract(shifter_in_inst_data_o,16);
        else
          posn(16) <= sign_bit;
        end if;
        if when_ssisniffer_l109_17 = '1' then
          posn(17) <= pkg_extract(shifter_in_inst_data_o,17);
        else
          posn(17) <= sign_bit;
        end if;
        if when_ssisniffer_l109_18 = '1' then
          posn(18) <= pkg_extract(shifter_in_inst_data_o,18);
        else
          posn(18) <= sign_bit;
        end if;
        if when_ssisniffer_l109_19 = '1' then
          posn(19) <= pkg_extract(shifter_in_inst_data_o,19);
        else
          posn(19) <= sign_bit;
        end if;
        if when_ssisniffer_l109_20 = '1' then
          posn(20) <= pkg_extract(shifter_in_inst_data_o,20);
        else
          posn(20) <= sign_bit;
        end if;
        if when_ssisniffer_l109_21 = '1' then
          posn(21) <= pkg_extract(shifter_in_inst_data_o,21);
        else
          posn(21) <= sign_bit;
        end if;
        if when_ssisniffer_l109_22 = '1' then
          posn(22) <= pkg_extract(shifter_in_inst_data_o,22);
        else
          posn(22) <= sign_bit;
        end if;
        if when_ssisniffer_l109_23 = '1' then
          posn(23) <= pkg_extract(shifter_in_inst_data_o,23);
        else
          posn(23) <= sign_bit;
        end if;
        if when_ssisniffer_l109_24 = '1' then
          posn(24) <= pkg_extract(shifter_in_inst_data_o,24);
        else
          posn(24) <= sign_bit;
        end if;
        if when_ssisniffer_l109_25 = '1' then
          posn(25) <= pkg_extract(shifter_in_inst_data_o,25);
        else
          posn(25) <= sign_bit;
        end if;
        if when_ssisniffer_l109_26 = '1' then
          posn(26) <= pkg_extract(shifter_in_inst_data_o,26);
        else
          posn(26) <= sign_bit;
        end if;
        if when_ssisniffer_l109_27 = '1' then
          posn(27) <= pkg_extract(shifter_in_inst_data_o,27);
        else
          posn(27) <= sign_bit;
        end if;
        if when_ssisniffer_l109_28 = '1' then
          posn(28) <= pkg_extract(shifter_in_inst_data_o,28);
        else
          posn(28) <= sign_bit;
        end if;
        if when_ssisniffer_l109_29 = '1' then
          posn(29) <= pkg_extract(shifter_in_inst_data_o,29);
        else
          posn(29) <= sign_bit;
        end if;
        if when_ssisniffer_l109_30 = '1' then
          posn(30) <= pkg_extract(shifter_in_inst_data_o,30);
        else
          posn(30) <= sign_bit;
        end if;
        if when_ssisniffer_l109_31 = '1' then
          posn(31) <= pkg_extract(shifter_in_inst_data_o,31);
        else
          posn(31) <= sign_bit;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity ssi_error_detect is
  port(
    serial_dat_i : in std_logic;
    ssi_frame_i : in std_logic;
    link_up_o : out std_logic;
    clk_i : in std_logic
  );

end ssi_error_detect;

architecture arch of ssi_error_detect is

  signal ssi_frame_prev : std_logic;
  signal timeout_cnt_en : std_logic;
  signal timeout_ctr : unsigned(10 downto 0);
  signal frame_start : std_logic;
  signal frame_end : std_logic;
  signal link_up : std_logic;
  signal when_ssierrordetect_l34 : std_logic;
  signal when_ssierrordetect_l42 : std_logic;
  signal when_ssierrordetect_l38 : std_logic;
begin
  when_ssierrordetect_l34 <= (ssi_frame_i and (not ssi_frame_prev));
  when_ssierrordetect_l42 <= pkg_toStdLogic(timeout_ctr = pkg_unsigned("10011100001"));
  when_ssierrordetect_l38 <= ((not ssi_frame_i) and ssi_frame_prev);
  link_up_o <= link_up;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      ssi_frame_prev <= ssi_frame_i;
      if when_ssierrordetect_l34 = '1' then
        frame_start <= serial_dat_i;
        timeout_cnt_en <= pkg_toStdLogic(false);
      else
        if when_ssierrordetect_l38 = '1' then
          timeout_cnt_en <= pkg_toStdLogic(true);
          timeout_ctr <= pkg_unsigned("00000000000");
        else
          if timeout_cnt_en = '1' then
            if when_ssierrordetect_l42 = '1' then
              frame_end <= serial_dat_i;
              timeout_ctr <= pkg_unsigned("00000000000");
              timeout_cnt_en <= pkg_toStdLogic(false);
            else
              timeout_ctr <= (timeout_ctr + pkg_unsigned("00000000001"));
            end if;
          end if;
        end if;
      end if;
      link_up <= (frame_start and (not frame_end));
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity biss_master is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    BITS : in std_logic_vector(7 downto 0);
    link_up_o : out std_logic;
    health_o : out std_logic_vector(31 downto 0);
    CLK_PERIOD : in std_logic_vector(31 downto 0);
    FRAME_PERIOD : in std_logic_vector(31 downto 0);
    biss_sck_o : out std_logic;
    biss_dat_i : in std_logic;
    posn_o : out std_logic_vector(31 downto 0);
    posn_valid_o : out std_logic;
    clk_i : in std_logic
  );

end biss_master;

architecture arch of biss_master is
  signal clock_train_inst_reset_i : std_logic;
  signal biss_crc_inst_reset_i : std_logic;
  signal biss_crc_inst_bitstrb_i : std_logic;
  signal frame_presc_pulse_o : std_logic;
  signal clock_train_inst_clock_pulse_o : std_logic;
  signal clock_train_inst_active_o : std_logic;
  signal clock_train_inst_busy_o : std_logic;
  signal biss_crc_inst_crc_o : std_logic_vector(5 downto 0);
  signal shifter_data_in_inst_data_o : std_logic_vector(31 downto 0);
  signal shifter_data_in_inst_data_valid_o : std_logic;
  signal shifter_nEnW_in_inst_data_o : std_logic_vector(1 downto 0);
  signal shifter_nEnW_in_inst_data_valid_o : std_logic;
  signal shifter_CRC_in_inst_data_o : std_logic_vector(5 downto 0);
  signal shifter_CRC_in_inst_data_valid_o : std_logic;

  signal c_LINE_DELAY : unsigned(12 downto 0);
  signal c_timeout : unsigned(12 downto 0);
  signal c_MAX_START_TIMEOUT : unsigned(12 downto 0);
  signal uSTART_ZERO : unsigned(7 downto 0);
  signal uBITS : unsigned(7 downto 0);
  signal uSTATUS_BITS : unsigned(7 downto 0);
  signal uCRC_BITS : unsigned(7 downto 0);
  signal DATA_BITS : std_logic_vector(7 downto 0);
  signal SM_DATA : biss_master_t_SM_DATA;
  signal data_cnt : unsigned(7 downto 0);
  signal start_line_delay_cnt : std_logic;
  signal line_delay_cnt : unsigned(12 downto 0);
  signal timeout_cnt : unsigned(12 downto 0);
  signal start_timeout : unsigned(12 downto 0);
  signal crc_reset : std_logic := pkg_toStdLogic(false);
  signal biss_clk_reset : std_logic;
  signal data_enable_i : std_logic;
  signal nEnW_enable_i : std_logic;
  signal crc_enable_i : std_logic;
  signal enable_cnt_i : std_logic;
  signal link_up : std_logic;
  signal link_up_crc_nEbit : std_logic;
  signal health_biss_master : std_logic_vector(31 downto 0);
  signal posn : std_logic_vector(31 downto 0);
  signal posn_valid : std_logic;
  signal clock_train_inst_clock_pulse_o_regNext : std_logic;
  signal biss_sck_rising_edge : std_logic;
  signal when_bissmaster_l146 : std_logic;
  signal when_bissmaster_l148 : std_logic;
  signal when_bissmaster_l153 : std_logic;
  signal when_bissmaster_l162 : std_logic;
  signal when_bissmaster_l172 : std_logic;
  signal when_bissmaster_l177 : std_logic;
  signal when_bissmaster_l189 : std_logic;
  signal when_bissmaster_l207 : std_logic;
  signal when_bissmaster_l212 : std_logic;
  signal when_bissmaster_l224 : std_logic;
  signal when_bissmaster_l229 : std_logic;
  signal when_bissmaster_l239 : std_logic;
  signal when_bissmaster_l251 : std_logic;
  signal sign_bit : std_logic;
  signal when_bissmaster_l270 : std_logic;
  signal when_bissmaster_l274 : std_logic;
  signal when_bissmaster_l286 : std_logic;
  signal when_bissmaster_l286_1 : std_logic;
  signal when_bissmaster_l286_2 : std_logic;
  signal when_bissmaster_l286_3 : std_logic;
  signal when_bissmaster_l286_4 : std_logic;
  signal when_bissmaster_l286_5 : std_logic;
  signal when_bissmaster_l286_6 : std_logic;
  signal when_bissmaster_l286_7 : std_logic;
  signal when_bissmaster_l286_8 : std_logic;
  signal when_bissmaster_l286_9 : std_logic;
  signal when_bissmaster_l286_10 : std_logic;
  signal when_bissmaster_l286_11 : std_logic;
  signal when_bissmaster_l286_12 : std_logic;
  signal when_bissmaster_l286_13 : std_logic;
  signal when_bissmaster_l286_14 : std_logic;
  signal when_bissmaster_l286_15 : std_logic;
  signal when_bissmaster_l286_16 : std_logic;
  signal when_bissmaster_l286_17 : std_logic;
  signal when_bissmaster_l286_18 : std_logic;
  signal when_bissmaster_l286_19 : std_logic;
  signal when_bissmaster_l286_20 : std_logic;
  signal when_bissmaster_l286_21 : std_logic;
  signal when_bissmaster_l286_22 : std_logic;
  signal when_bissmaster_l286_23 : std_logic;
  signal when_bissmaster_l286_24 : std_logic;
  signal when_bissmaster_l286_25 : std_logic;
  signal when_bissmaster_l286_26 : std_logic;
  signal when_bissmaster_l286_27 : std_logic;
  signal when_bissmaster_l286_28 : std_logic;
  signal when_bissmaster_l286_29 : std_logic;
  signal when_bissmaster_l286_30 : std_logic;
  signal when_bissmaster_l286_31 : std_logic;
  signal when_bissmaster_l278 : std_logic;
begin
  frame_presc : entity work.prescaler
    port map ( 
      reset_i => reset_i,
      PERIOD => FRAME_PERIOD,
      pulse_o => frame_presc_pulse_o,
      clk_i => clk_i 
    );
  clock_train_inst : entity work.biss_clock_gen
    port map ( 
      reset_i => clock_train_inst_reset_i,
      N => DATA_BITS,
      CLK_PERIOD => CLK_PERIOD,
      start_i => frame_presc_pulse_o,
      enable_cnt_i => enable_cnt_i,
      clock_pulse_o => clock_train_inst_clock_pulse_o,
      active_o => clock_train_inst_active_o,
      busy_o => clock_train_inst_busy_o,
      clk_i => clk_i 
    );
  biss_crc_inst : entity work.biss_crc
    port map ( 
      reset_i => biss_crc_inst_reset_i,
      bitval_i => biss_dat_i,
      bitstrb_i => biss_crc_inst_bitstrb_i,
      crc_o => biss_crc_inst_crc_o,
      clk_i => clk_i 
    );
  shifter_data_in_inst : entity work.shifter_in
    port map ( 
      reset_i => reset_i,
      ENCODING => ENCODING,
      enable_i => data_enable_i,
      clock_i => biss_sck_rising_edge,
      data_i => biss_dat_i,
      data_o => shifter_data_in_inst_data_o,
      data_valid_o => shifter_data_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  shifter_nEnW_in_inst : entity work.shifter_in_3
    port map ( 
      reset_i => reset_i,
      ENCODING => pkg_stdLogicVector("00"),
      enable_i => nEnW_enable_i,
      clock_i => biss_sck_rising_edge,
      data_i => biss_dat_i,
      data_o => shifter_nEnW_in_inst_data_o,
      data_valid_o => shifter_nEnW_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  shifter_CRC_in_inst : entity work.shifter_in_4
    port map ( 
      reset_i => reset_i,
      ENCODING => pkg_stdLogicVector("00"),
      enable_i => crc_enable_i,
      clock_i => biss_sck_rising_edge,
      data_i => biss_dat_i,
      data_o => shifter_CRC_in_inst_data_o,
      data_valid_o => shifter_CRC_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  c_LINE_DELAY <= pkg_unsigned("1001110001000");
  c_timeout <= pkg_unsigned("0100111000100");
  c_MAX_START_TIMEOUT <= pkg_unsigned("1001110001000");
  uSTART_ZERO <= pkg_unsigned("00000001");
  uBITS <= unsigned(BITS);
  uSTATUS_BITS <= pkg_unsigned("00000010");
  uCRC_BITS <= pkg_unsigned("00000110");
  DATA_BITS <= std_logic_vector(((((uSTART_ZERO + uBITS) - pkg_unsigned("00000001")) + uSTATUS_BITS) + uCRC_BITS));
  link_up_o <= (link_up and link_up_crc_nEbit);
  health_o <= health_biss_master;
  posn_o <= posn;
  posn_valid_o <= posn_valid;
  clock_train_inst_reset_i <= (reset_i or biss_clk_reset);
  biss_sck_o <= clock_train_inst_clock_pulse_o;
  biss_sck_rising_edge <= (clock_train_inst_clock_pulse_o and (not clock_train_inst_clock_pulse_o_regNext));
  biss_crc_inst_reset_i <= (reset_i or crc_reset);
  biss_crc_inst_bitstrb_i <= ((data_enable_i or nEnW_enable_i) and biss_sck_rising_edge);
  when_bissmaster_l146 <= (not clock_train_inst_clock_pulse_o);
  when_bissmaster_l148 <= (not biss_dat_i);
  when_bissmaster_l153 <= pkg_toStdLogic(c_LINE_DELAY <= line_delay_cnt);
  when_bissmaster_l162 <= (not biss_dat_i);
  when_bissmaster_l172 <= pkg_toStdLogic(start_timeout = c_MAX_START_TIMEOUT);
  when_bissmaster_l177 <= (biss_sck_rising_edge and biss_dat_i);
  when_bissmaster_l189 <= (not biss_dat_i);
  when_bissmaster_l207 <= pkg_toStdLogic(data_cnt = (uBITS - pkg_unsigned("00000001")));
  when_bissmaster_l212 <= pkg_toStdLogic(data_cnt = uBITS);
  when_bissmaster_l224 <= pkg_toStdLogic(data_cnt = ((uBITS + uSTATUS_BITS) - pkg_unsigned("00000001")));
  when_bissmaster_l229 <= pkg_toStdLogic(data_cnt = (uBITS + uSTATUS_BITS));
  when_bissmaster_l239 <= pkg_toStdLogic(data_cnt = (((uBITS + uSTATUS_BITS) + uCRC_BITS) - pkg_unsigned("00000001")));
  when_bissmaster_l251 <= pkg_toStdLogic(timeout_cnt = c_timeout);
  sign_bit <= pkg_extract(shifter_data_in_inst_data_o,to_integer(pkg_resize((uBITS - pkg_unsigned("00000001")),5)));
  when_bissmaster_l270 <= (not link_up);
  when_bissmaster_l274 <= pkg_toStdLogic(shifter_CRC_in_inst_data_o /= biss_crc_inst_crc_o);
  when_bissmaster_l286 <= pkg_toStdLogic(pkg_unsigned("00000000") < uBITS);
  when_bissmaster_l286_1 <= pkg_toStdLogic(pkg_unsigned("00000001") < uBITS);
  when_bissmaster_l286_2 <= pkg_toStdLogic(pkg_unsigned("00000010") < uBITS);
  when_bissmaster_l286_3 <= pkg_toStdLogic(pkg_unsigned("00000011") < uBITS);
  when_bissmaster_l286_4 <= pkg_toStdLogic(pkg_unsigned("00000100") < uBITS);
  when_bissmaster_l286_5 <= pkg_toStdLogic(pkg_unsigned("00000101") < uBITS);
  when_bissmaster_l286_6 <= pkg_toStdLogic(pkg_unsigned("00000110") < uBITS);
  when_bissmaster_l286_7 <= pkg_toStdLogic(pkg_unsigned("00000111") < uBITS);
  when_bissmaster_l286_8 <= pkg_toStdLogic(pkg_unsigned("00001000") < uBITS);
  when_bissmaster_l286_9 <= pkg_toStdLogic(pkg_unsigned("00001001") < uBITS);
  when_bissmaster_l286_10 <= pkg_toStdLogic(pkg_unsigned("00001010") < uBITS);
  when_bissmaster_l286_11 <= pkg_toStdLogic(pkg_unsigned("00001011") < uBITS);
  when_bissmaster_l286_12 <= pkg_toStdLogic(pkg_unsigned("00001100") < uBITS);
  when_bissmaster_l286_13 <= pkg_toStdLogic(pkg_unsigned("00001101") < uBITS);
  when_bissmaster_l286_14 <= pkg_toStdLogic(pkg_unsigned("00001110") < uBITS);
  when_bissmaster_l286_15 <= pkg_toStdLogic(pkg_unsigned("00001111") < uBITS);
  when_bissmaster_l286_16 <= pkg_toStdLogic(pkg_unsigned("00010000") < uBITS);
  when_bissmaster_l286_17 <= pkg_toStdLogic(pkg_unsigned("00010001") < uBITS);
  when_bissmaster_l286_18 <= pkg_toStdLogic(pkg_unsigned("00010010") < uBITS);
  when_bissmaster_l286_19 <= pkg_toStdLogic(pkg_unsigned("00010011") < uBITS);
  when_bissmaster_l286_20 <= pkg_toStdLogic(pkg_unsigned("00010100") < uBITS);
  when_bissmaster_l286_21 <= pkg_toStdLogic(pkg_unsigned("00010101") < uBITS);
  when_bissmaster_l286_22 <= pkg_toStdLogic(pkg_unsigned("00010110") < uBITS);
  when_bissmaster_l286_23 <= pkg_toStdLogic(pkg_unsigned("00010111") < uBITS);
  when_bissmaster_l286_24 <= pkg_toStdLogic(pkg_unsigned("00011000") < uBITS);
  when_bissmaster_l286_25 <= pkg_toStdLogic(pkg_unsigned("00011001") < uBITS);
  when_bissmaster_l286_26 <= pkg_toStdLogic(pkg_unsigned("00011010") < uBITS);
  when_bissmaster_l286_27 <= pkg_toStdLogic(pkg_unsigned("00011011") < uBITS);
  when_bissmaster_l286_28 <= pkg_toStdLogic(pkg_unsigned("00011100") < uBITS);
  when_bissmaster_l286_29 <= pkg_toStdLogic(pkg_unsigned("00011101") < uBITS);
  when_bissmaster_l286_30 <= pkg_toStdLogic(pkg_unsigned("00011110") < uBITS);
  when_bissmaster_l286_31 <= pkg_toStdLogic(pkg_unsigned("00011111") < uBITS);
  when_bissmaster_l278 <= (not pkg_extract(shifter_nEnW_in_inst_data_o,1));
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if reset_i = '1' then
        crc_reset <= pkg_toStdLogic(false);
      else
        case SM_DATA is
          when pkg_enum.STATE_SYNCH =>
            crc_reset <= pkg_toStdLogic(false);
          when pkg_enum.STATE_ACK =>
          when pkg_enum.STATE_START =>
            if when_bissmaster_l172 = '0' then
              if when_bissmaster_l177 = '1' then
                crc_reset <= pkg_toStdLogic(true);
              end if;
            end if;
          when pkg_enum.STATE_ZERO =>
            if biss_sck_rising_edge = '1' then
              if when_bissmaster_l189 = '1' then
                crc_reset <= pkg_toStdLogic(false);
              end if;
            end if;
          when pkg_enum.STATE_DATA =>
          when pkg_enum.STATE_nEnW =>
          when pkg_enum.STATE_CRC =>
          when others =>
        end case;
      end if;
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      clock_train_inst_clock_pulse_o_regNext <= clock_train_inst_clock_pulse_o;
      line_delay_cnt <= pkg_unsigned("0000000000000");
      if reset_i = '1' then
        crc_enable_i <= pkg_toStdLogic(false);
        enable_cnt_i <= pkg_toStdLogic(false);
        data_enable_i <= pkg_toStdLogic(false);
        nEnW_enable_i <= pkg_toStdLogic(false);
        start_timeout <= pkg_unsigned("0000000000000");
        data_cnt <= pkg_unsigned("00000000");
        timeout_cnt <= pkg_unsigned("0000000000000");
        biss_clk_reset <= pkg_toStdLogic(true);
        link_up <= pkg_toStdLogic(false);
        start_line_delay_cnt <= pkg_toStdLogic(false);
        SM_DATA <= pkg_enum.STATE_SYNCH;
      else
        case SM_DATA is
          when pkg_enum.STATE_SYNCH =>
            biss_clk_reset <= pkg_toStdLogic(false);
            crc_enable_i <= pkg_toStdLogic(false);
            enable_cnt_i <= pkg_toStdLogic(false);
            data_enable_i <= pkg_toStdLogic(false);
            nEnW_enable_i <= pkg_toStdLogic(false);
            start_timeout <= pkg_unsigned("0000000000000");
            if start_line_delay_cnt = '1' then
              line_delay_cnt <= (line_delay_cnt + pkg_unsigned("0000000000001"));
            end if;
            if when_bissmaster_l146 = '1' then
              start_line_delay_cnt <= pkg_toStdLogic(true);
              if when_bissmaster_l148 = '1' then
                data_cnt <= pkg_unsigned("00000000");
                timeout_cnt <= pkg_unsigned("0000000000000");
                SM_DATA <= pkg_enum.STATE_ACK;
                start_line_delay_cnt <= pkg_toStdLogic(false);
              else
                if when_bissmaster_l153 = '1' then
                  SM_DATA <= pkg_enum.STATE_SYNCH;
                  biss_clk_reset <= pkg_toStdLogic(true);
                  start_line_delay_cnt <= pkg_toStdLogic(false);
                  link_up <= pkg_toStdLogic(false);
                end if;
              end if;
            end if;
          when pkg_enum.STATE_ACK =>
            if biss_sck_rising_edge = '1' then
              if when_bissmaster_l162 = '1' then
                SM_DATA <= pkg_enum.STATE_START;
              else
                SM_DATA <= pkg_enum.STATE_SYNCH;
                biss_clk_reset <= pkg_toStdLogic(true);
                start_line_delay_cnt <= pkg_toStdLogic(false);
                link_up <= pkg_toStdLogic(false);
              end if;
            end if;
          when pkg_enum.STATE_START =>
            if when_bissmaster_l172 = '1' then
              start_timeout <= pkg_unsigned("0000000000000");
              SM_DATA <= pkg_enum.STATE_SYNCH;
              biss_clk_reset <= pkg_toStdLogic(true);
              start_line_delay_cnt <= pkg_toStdLogic(false);
              link_up <= pkg_toStdLogic(false);
            else
              start_timeout <= (start_timeout + pkg_unsigned("0000000000001"));
              if when_bissmaster_l177 = '1' then
                SM_DATA <= pkg_enum.STATE_ZERO;
                start_timeout <= pkg_unsigned("0000000000000");
              end if;
            end if;
          when pkg_enum.STATE_ZERO =>
            if biss_sck_rising_edge = '1' then
              if when_bissmaster_l189 = '1' then
                enable_cnt_i <= pkg_toStdLogic(true);
                data_enable_i <= pkg_toStdLogic(true);
                SM_DATA <= pkg_enum.STATE_DATA;
              else
                SM_DATA <= pkg_enum.STATE_SYNCH;
                biss_clk_reset <= pkg_toStdLogic(true);
                start_line_delay_cnt <= pkg_toStdLogic(false);
                link_up <= pkg_toStdLogic(false);
              end if;
            end if;
          when pkg_enum.STATE_DATA =>
            if biss_sck_rising_edge = '1' then
              data_cnt <= (data_cnt + pkg_unsigned("00000001"));
              if when_bissmaster_l207 = '1' then
                data_enable_i <= pkg_toStdLogic(false);
                nEnW_enable_i <= pkg_toStdLogic(true);
              end if;
              if when_bissmaster_l212 = '1' then
                SM_DATA <= pkg_enum.STATE_nEnW;
              end if;
            end if;
          when pkg_enum.STATE_nEnW =>
            if biss_sck_rising_edge = '1' then
              data_cnt <= (data_cnt + pkg_unsigned("00000001"));
              if when_bissmaster_l224 = '1' then
                nEnW_enable_i <= pkg_toStdLogic(false);
                crc_enable_i <= pkg_toStdLogic(true);
              end if;
              if when_bissmaster_l229 = '1' then
                SM_DATA <= pkg_enum.STATE_CRC;
              end if;
            end if;
          when pkg_enum.STATE_CRC =>
            if biss_sck_rising_edge = '1' then
              data_cnt <= (data_cnt + pkg_unsigned("00000001"));
              if when_bissmaster_l239 = '1' then
                crc_enable_i <= pkg_toStdLogic(false);
                SM_DATA <= pkg_enum.STATE_TIMEOUT;
              end if;
            end if;
          when others =>
            enable_cnt_i <= pkg_toStdLogic(false);
            timeout_cnt <= (timeout_cnt + pkg_unsigned("0000000000001"));
            if when_bissmaster_l251 = '1' then
              SM_DATA <= pkg_enum.STATE_SYNCH;
              link_up <= pkg_toStdLogic(true);
              start_line_delay_cnt <= pkg_toStdLogic(false);
            end if;
        end case;
      end if;
      if reset_i = '1' then
        posn_valid <= pkg_toStdLogic(false);
        link_up_crc_nEbit <= pkg_toStdLogic(false);
        health_biss_master <= pkg_stdLogicVector("00000000000000000000000000000010");
      else
        if when_bissmaster_l270 = '1' then
          posn_valid <= pkg_toStdLogic(false);
          health_biss_master <= pkg_stdLogicVector("00000000000000000000000000000010");
        else
          if shifter_CRC_in_inst_data_valid_o = '1' then
            if when_bissmaster_l274 = '1' then
              health_biss_master <= pkg_stdLogicVector("00000000000000000000000000000011");
              posn_valid <= pkg_toStdLogic(false);
              link_up_crc_nEbit <= pkg_toStdLogic(false);
            else
              if when_bissmaster_l278 = '1' then
                health_biss_master <= pkg_stdLogicVector("00000000000000000000000000000100");
                posn_valid <= pkg_toStdLogic(false);
                link_up_crc_nEbit <= pkg_toStdLogic(false);
              else
                posn_valid <= pkg_toStdLogic(true);
                if when_bissmaster_l286 = '1' then
                  posn(0) <= pkg_extract(shifter_data_in_inst_data_o,0);
                else
                  posn(0) <= sign_bit;
                end if;
                if when_bissmaster_l286_1 = '1' then
                  posn(1) <= pkg_extract(shifter_data_in_inst_data_o,1);
                else
                  posn(1) <= sign_bit;
                end if;
                if when_bissmaster_l286_2 = '1' then
                  posn(2) <= pkg_extract(shifter_data_in_inst_data_o,2);
                else
                  posn(2) <= sign_bit;
                end if;
                if when_bissmaster_l286_3 = '1' then
                  posn(3) <= pkg_extract(shifter_data_in_inst_data_o,3);
                else
                  posn(3) <= sign_bit;
                end if;
                if when_bissmaster_l286_4 = '1' then
                  posn(4) <= pkg_extract(shifter_data_in_inst_data_o,4);
                else
                  posn(4) <= sign_bit;
                end if;
                if when_bissmaster_l286_5 = '1' then
                  posn(5) <= pkg_extract(shifter_data_in_inst_data_o,5);
                else
                  posn(5) <= sign_bit;
                end if;
                if when_bissmaster_l286_6 = '1' then
                  posn(6) <= pkg_extract(shifter_data_in_inst_data_o,6);
                else
                  posn(6) <= sign_bit;
                end if;
                if when_bissmaster_l286_7 = '1' then
                  posn(7) <= pkg_extract(shifter_data_in_inst_data_o,7);
                else
                  posn(7) <= sign_bit;
                end if;
                if when_bissmaster_l286_8 = '1' then
                  posn(8) <= pkg_extract(shifter_data_in_inst_data_o,8);
                else
                  posn(8) <= sign_bit;
                end if;
                if when_bissmaster_l286_9 = '1' then
                  posn(9) <= pkg_extract(shifter_data_in_inst_data_o,9);
                else
                  posn(9) <= sign_bit;
                end if;
                if when_bissmaster_l286_10 = '1' then
                  posn(10) <= pkg_extract(shifter_data_in_inst_data_o,10);
                else
                  posn(10) <= sign_bit;
                end if;
                if when_bissmaster_l286_11 = '1' then
                  posn(11) <= pkg_extract(shifter_data_in_inst_data_o,11);
                else
                  posn(11) <= sign_bit;
                end if;
                if when_bissmaster_l286_12 = '1' then
                  posn(12) <= pkg_extract(shifter_data_in_inst_data_o,12);
                else
                  posn(12) <= sign_bit;
                end if;
                if when_bissmaster_l286_13 = '1' then
                  posn(13) <= pkg_extract(shifter_data_in_inst_data_o,13);
                else
                  posn(13) <= sign_bit;
                end if;
                if when_bissmaster_l286_14 = '1' then
                  posn(14) <= pkg_extract(shifter_data_in_inst_data_o,14);
                else
                  posn(14) <= sign_bit;
                end if;
                if when_bissmaster_l286_15 = '1' then
                  posn(15) <= pkg_extract(shifter_data_in_inst_data_o,15);
                else
                  posn(15) <= sign_bit;
                end if;
                if when_bissmaster_l286_16 = '1' then
                  posn(16) <= pkg_extract(shifter_data_in_inst_data_o,16);
                else
                  posn(16) <= sign_bit;
                end if;
                if when_bissmaster_l286_17 = '1' then
                  posn(17) <= pkg_extract(shifter_data_in_inst_data_o,17);
                else
                  posn(17) <= sign_bit;
                end if;
                if when_bissmaster_l286_18 = '1' then
                  posn(18) <= pkg_extract(shifter_data_in_inst_data_o,18);
                else
                  posn(18) <= sign_bit;
                end if;
                if when_bissmaster_l286_19 = '1' then
                  posn(19) <= pkg_extract(shifter_data_in_inst_data_o,19);
                else
                  posn(19) <= sign_bit;
                end if;
                if when_bissmaster_l286_20 = '1' then
                  posn(20) <= pkg_extract(shifter_data_in_inst_data_o,20);
                else
                  posn(20) <= sign_bit;
                end if;
                if when_bissmaster_l286_21 = '1' then
                  posn(21) <= pkg_extract(shifter_data_in_inst_data_o,21);
                else
                  posn(21) <= sign_bit;
                end if;
                if when_bissmaster_l286_22 = '1' then
                  posn(22) <= pkg_extract(shifter_data_in_inst_data_o,22);
                else
                  posn(22) <= sign_bit;
                end if;
                if when_bissmaster_l286_23 = '1' then
                  posn(23) <= pkg_extract(shifter_data_in_inst_data_o,23);
                else
                  posn(23) <= sign_bit;
                end if;
                if when_bissmaster_l286_24 = '1' then
                  posn(24) <= pkg_extract(shifter_data_in_inst_data_o,24);
                else
                  posn(24) <= sign_bit;
                end if;
                if when_bissmaster_l286_25 = '1' then
                  posn(25) <= pkg_extract(shifter_data_in_inst_data_o,25);
                else
                  posn(25) <= sign_bit;
                end if;
                if when_bissmaster_l286_26 = '1' then
                  posn(26) <= pkg_extract(shifter_data_in_inst_data_o,26);
                else
                  posn(26) <= sign_bit;
                end if;
                if when_bissmaster_l286_27 = '1' then
                  posn(27) <= pkg_extract(shifter_data_in_inst_data_o,27);
                else
                  posn(27) <= sign_bit;
                end if;
                if when_bissmaster_l286_28 = '1' then
                  posn(28) <= pkg_extract(shifter_data_in_inst_data_o,28);
                else
                  posn(28) <= sign_bit;
                end if;
                if when_bissmaster_l286_29 = '1' then
                  posn(29) <= pkg_extract(shifter_data_in_inst_data_o,29);
                else
                  posn(29) <= sign_bit;
                end if;
                if when_bissmaster_l286_30 = '1' then
                  posn(30) <= pkg_extract(shifter_data_in_inst_data_o,30);
                else
                  posn(30) <= sign_bit;
                end if;
                if when_bissmaster_l286_31 = '1' then
                  posn(31) <= pkg_extract(shifter_data_in_inst_data_o,31);
                else
                  posn(31) <= sign_bit;
                end if;
                link_up_crc_nEbit <= pkg_toStdLogic(true);
                health_biss_master <= pkg_stdLogicVector("00000000000000000000000000000000");
              end if;
            end if;
          else
            posn_valid <= pkg_toStdLogic(false);
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity biss_sniffer is
  port(
    reset_i : in std_logic;
    ENCODING : in std_logic_vector(1 downto 0);
    BITS : in std_logic_vector(7 downto 0);
    link_up_o : out std_logic;
    health_o : out std_logic_vector(31 downto 0);
    error_o : out std_logic;
    ssi_sck_i : in std_logic;
    ssi_dat_i : in std_logic;
    posn_o : out std_logic_vector(31 downto 0);
    clk_i : in std_logic
  );

end biss_sniffer;

architecture arch of biss_sniffer is
  signal biss_crc_inst_reset_i : std_logic;
  signal biss_crc_inst_bitstrb_i : std_logic;
  signal link_detect_inst_link_up_o : std_logic;
  signal data_in_inst_data_o : std_logic_vector(31 downto 0);
  signal data_in_inst_data_valid_o : std_logic;
  signal nError_in_inst_data_o : std_logic_vector(1 downto 0);
  signal nError_in_inst_data_valid_o : std_logic;
  signal crc_in_inst_data_o : std_logic_vector(5 downto 0);
  signal crc_in_inst_data_valid_o : std_logic;
  signal biss_crc_inst_crc_o : std_logic_vector(5 downto 0);

  signal uBITS : unsigned(7 downto 0);
  signal uSTATUS_BITS : unsigned(7 downto 0);
  signal uCRC_BITS : unsigned(7 downto 0);
  signal DATA_BITS : unsigned(7 downto 0);
  signal data_count : unsigned(7 downto 0);
  signal biss_fsm : biss_sniffer_biss_fsm_t;
  signal biss_frame : std_logic;
  signal data_valid : std_logic;
  signal nError_valid : std_logic;
  signal crc_valid : std_logic;
  signal health_biss_sniffer : std_logic_vector(31 downto 0);
  signal link_up_reg : std_logic;
  signal posn : std_logic_vector(31 downto 0);
  signal ssi_sck_i_regNext : std_logic;
  signal serial_clock_rise : std_logic;
  signal ssi_dat_i_regNext : std_logic;
  signal serial_data_rise : std_logic;
  signal reset : std_logic;
  signal when_bisssniffer_l90 : std_logic;
  signal when_bisssniffer_l91 : std_logic;
  signal when_bisssniffer_l92 : std_logic;
  signal when_bisssniffer_l93 : std_logic;
  signal when_bisssniffer_l94 : std_logic;
  signal when_bisssniffer_l99 : std_logic;
  signal when_bisssniffer_l102 : std_logic;
  signal in_range : std_logic;
  signal in_data : std_logic;
  signal in_nError : std_logic;
  signal when_bisssniffer_l121 : std_logic;
  signal sign_bit : std_logic;
  signal when_bisssniffer_l162 : std_logic;
  signal when_bisssniffer_l165 : std_logic;
  signal when_bisssniffer_l172 : std_logic;
  signal when_bisssniffer_l172_1 : std_logic;
  signal when_bisssniffer_l172_2 : std_logic;
  signal when_bisssniffer_l172_3 : std_logic;
  signal when_bisssniffer_l172_4 : std_logic;
  signal when_bisssniffer_l172_5 : std_logic;
  signal when_bisssniffer_l172_6 : std_logic;
  signal when_bisssniffer_l172_7 : std_logic;
  signal when_bisssniffer_l172_8 : std_logic;
  signal when_bisssniffer_l172_9 : std_logic;
  signal when_bisssniffer_l172_10 : std_logic;
  signal when_bisssniffer_l172_11 : std_logic;
  signal when_bisssniffer_l172_12 : std_logic;
  signal when_bisssniffer_l172_13 : std_logic;
  signal when_bisssniffer_l172_14 : std_logic;
  signal when_bisssniffer_l172_15 : std_logic;
  signal when_bisssniffer_l172_16 : std_logic;
  signal when_bisssniffer_l172_17 : std_logic;
  signal when_bisssniffer_l172_18 : std_logic;
  signal when_bisssniffer_l172_19 : std_logic;
  signal when_bisssniffer_l172_20 : std_logic;
  signal when_bisssniffer_l172_21 : std_logic;
  signal when_bisssniffer_l172_22 : std_logic;
  signal when_bisssniffer_l172_23 : std_logic;
  signal when_bisssniffer_l172_24 : std_logic;
  signal when_bisssniffer_l172_25 : std_logic;
  signal when_bisssniffer_l172_26 : std_logic;
  signal when_bisssniffer_l172_27 : std_logic;
  signal when_bisssniffer_l172_28 : std_logic;
  signal when_bisssniffer_l172_29 : std_logic;
  signal when_bisssniffer_l172_30 : std_logic;
  signal when_bisssniffer_l172_31 : std_logic;
  signal when_bisssniffer_l167 : std_logic;
begin
  link_detect_inst : entity work.serial_link_detect
    port map ( 
      reset_i => reset_i,
      clock_i => ssi_sck_i,
      active_i => biss_frame,
      link_up_o => link_detect_inst_link_up_o,
      clk_i => clk_i 
    );
  data_in_inst : entity work.shifter_in
    port map ( 
      reset_i => reset,
      ENCODING => ENCODING,
      enable_i => data_valid,
      clock_i => serial_clock_rise,
      data_i => ssi_dat_i,
      data_o => data_in_inst_data_o,
      data_valid_o => data_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  nError_in_inst : entity work.shifter_in_3
    port map ( 
      reset_i => reset,
      ENCODING => pkg_stdLogicVector("00"),
      enable_i => nError_valid,
      clock_i => serial_clock_rise,
      data_i => ssi_dat_i,
      data_o => nError_in_inst_data_o,
      data_valid_o => nError_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  crc_in_inst : entity work.shifter_in_4
    port map ( 
      reset_i => reset,
      ENCODING => pkg_stdLogicVector("00"),
      enable_i => crc_valid,
      clock_i => serial_clock_rise,
      data_i => ssi_dat_i,
      data_o => crc_in_inst_data_o,
      data_valid_o => crc_in_inst_data_valid_o,
      clk_i => clk_i 
    );
  biss_crc_inst : entity work.biss_crc
    port map ( 
      reset_i => biss_crc_inst_reset_i,
      bitval_i => ssi_dat_i,
      bitstrb_i => biss_crc_inst_bitstrb_i,
      crc_o => biss_crc_inst_crc_o,
      clk_i => clk_i 
    );
  uBITS <= unsigned(BITS);
  uSTATUS_BITS <= pkg_unsigned("00000010");
  uCRC_BITS <= pkg_unsigned("00000110");
  DATA_BITS <= ((uBITS + uSTATUS_BITS) + uCRC_BITS);
  link_up_o <= link_up_reg;
  posn_o <= posn;
  serial_clock_rise <= (ssi_sck_i and (not ssi_sck_i_regNext));
  serial_data_rise <= (ssi_dat_i and (not ssi_dat_i_regNext));
  reset <= (reset_i or (not link_detect_inst_link_up_o));
  when_bisssniffer_l90 <= ((not ssi_sck_i) and (not ssi_dat_i));
  when_bisssniffer_l91 <= (serial_clock_rise and (not ssi_dat_i));
  when_bisssniffer_l92 <= (serial_clock_rise and ssi_dat_i);
  when_bisssniffer_l93 <= (serial_clock_rise and (not ssi_dat_i));
  when_bisssniffer_l94 <= pkg_toStdLogic(data_count = DATA_BITS);
  when_bisssniffer_l99 <= (pkg_toStdLogic(biss_fsm = pkg_enum.IDLE) and (not ssi_sck_i));
  when_bisssniffer_l102 <= pkg_toStdLogic(biss_fsm = pkg_enum.TIMEOUT);
  in_range <= pkg_toStdLogic(biss_fsm = pkg_enum.DATA_RANGE);
  in_data <= pkg_toStdLogic(data_count <= (uBITS - pkg_unsigned("00000001")));
  in_nError <= ((not in_data) and pkg_toStdLogic(data_count <= ((uBITS + uSTATUS_BITS) - pkg_unsigned("00000001"))));
  when_bisssniffer_l121 <= pkg_toStdLogic(biss_fsm = pkg_enum.DATA_RANGE);
  biss_crc_inst_reset_i <= pkg_toStdLogic(biss_fsm = pkg_enum.START);
  biss_crc_inst_bitstrb_i <= (serial_clock_rise and (data_valid or nError_valid));
  sign_bit <= pkg_extract(data_in_inst_data_o,to_integer(pkg_resize((uBITS - pkg_unsigned("00000001")),5)));
  when_bisssniffer_l162 <= (not link_detect_inst_link_up_o);
  when_bisssniffer_l165 <= pkg_toStdLogic(crc_in_inst_data_o /= biss_crc_inst_crc_o);
  when_bisssniffer_l172 <= pkg_toStdLogic(pkg_unsigned("00000000") < uBITS);
  when_bisssniffer_l172_1 <= pkg_toStdLogic(pkg_unsigned("00000001") < uBITS);
  when_bisssniffer_l172_2 <= pkg_toStdLogic(pkg_unsigned("00000010") < uBITS);
  when_bisssniffer_l172_3 <= pkg_toStdLogic(pkg_unsigned("00000011") < uBITS);
  when_bisssniffer_l172_4 <= pkg_toStdLogic(pkg_unsigned("00000100") < uBITS);
  when_bisssniffer_l172_5 <= pkg_toStdLogic(pkg_unsigned("00000101") < uBITS);
  when_bisssniffer_l172_6 <= pkg_toStdLogic(pkg_unsigned("00000110") < uBITS);
  when_bisssniffer_l172_7 <= pkg_toStdLogic(pkg_unsigned("00000111") < uBITS);
  when_bisssniffer_l172_8 <= pkg_toStdLogic(pkg_unsigned("00001000") < uBITS);
  when_bisssniffer_l172_9 <= pkg_toStdLogic(pkg_unsigned("00001001") < uBITS);
  when_bisssniffer_l172_10 <= pkg_toStdLogic(pkg_unsigned("00001010") < uBITS);
  when_bisssniffer_l172_11 <= pkg_toStdLogic(pkg_unsigned("00001011") < uBITS);
  when_bisssniffer_l172_12 <= pkg_toStdLogic(pkg_unsigned("00001100") < uBITS);
  when_bisssniffer_l172_13 <= pkg_toStdLogic(pkg_unsigned("00001101") < uBITS);
  when_bisssniffer_l172_14 <= pkg_toStdLogic(pkg_unsigned("00001110") < uBITS);
  when_bisssniffer_l172_15 <= pkg_toStdLogic(pkg_unsigned("00001111") < uBITS);
  when_bisssniffer_l172_16 <= pkg_toStdLogic(pkg_unsigned("00010000") < uBITS);
  when_bisssniffer_l172_17 <= pkg_toStdLogic(pkg_unsigned("00010001") < uBITS);
  when_bisssniffer_l172_18 <= pkg_toStdLogic(pkg_unsigned("00010010") < uBITS);
  when_bisssniffer_l172_19 <= pkg_toStdLogic(pkg_unsigned("00010011") < uBITS);
  when_bisssniffer_l172_20 <= pkg_toStdLogic(pkg_unsigned("00010100") < uBITS);
  when_bisssniffer_l172_21 <= pkg_toStdLogic(pkg_unsigned("00010101") < uBITS);
  when_bisssniffer_l172_22 <= pkg_toStdLogic(pkg_unsigned("00010110") < uBITS);
  when_bisssniffer_l172_23 <= pkg_toStdLogic(pkg_unsigned("00010111") < uBITS);
  when_bisssniffer_l172_24 <= pkg_toStdLogic(pkg_unsigned("00011000") < uBITS);
  when_bisssniffer_l172_25 <= pkg_toStdLogic(pkg_unsigned("00011001") < uBITS);
  when_bisssniffer_l172_26 <= pkg_toStdLogic(pkg_unsigned("00011010") < uBITS);
  when_bisssniffer_l172_27 <= pkg_toStdLogic(pkg_unsigned("00011011") < uBITS);
  when_bisssniffer_l172_28 <= pkg_toStdLogic(pkg_unsigned("00011100") < uBITS);
  when_bisssniffer_l172_29 <= pkg_toStdLogic(pkg_unsigned("00011101") < uBITS);
  when_bisssniffer_l172_30 <= pkg_toStdLogic(pkg_unsigned("00011110") < uBITS);
  when_bisssniffer_l172_31 <= pkg_toStdLogic(pkg_unsigned("00011111") < uBITS);
  when_bisssniffer_l167 <= (not pkg_extract(nError_in_inst_data_o,1));
  health_o <= health_biss_sniffer;
  error_o <= (crc_in_inst_data_valid_o and (pkg_toStdLogic(crc_in_inst_data_o /= biss_crc_inst_crc_o) or (not pkg_extract(nError_in_inst_data_o,1))));
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      ssi_sck_i_regNext <= ssi_sck_i;
      ssi_dat_i_regNext <= ssi_dat_i;
      if reset = '1' then
        biss_fsm <= pkg_enum.IDLE;
        biss_frame <= pkg_toStdLogic(false);
        link_up_reg <= pkg_toStdLogic(false);
      else
        case biss_fsm is
          when pkg_enum.IDLE =>
            if when_bisssniffer_l90 = '1' then
              biss_fsm <= pkg_enum.ACK;
            end if;
          when pkg_enum.ACK =>
            if when_bisssniffer_l91 = '1' then
              biss_fsm <= pkg_enum.START;
            end if;
          when pkg_enum.START =>
            if when_bisssniffer_l92 = '1' then
              biss_fsm <= pkg_enum.WAIT_ZERO;
            end if;
          when pkg_enum.WAIT_ZERO =>
            if when_bisssniffer_l93 = '1' then
              biss_fsm <= pkg_enum.DATA_RANGE;
            end if;
          when pkg_enum.DATA_RANGE =>
            if when_bisssniffer_l94 = '1' then
              biss_fsm <= pkg_enum.TIMEOUT;
            end if;
          when others =>
            if serial_data_rise = '1' then
              biss_fsm <= pkg_enum.IDLE;
            end if;
        end case;
        if when_bisssniffer_l99 = '1' then
          biss_frame <= pkg_toStdLogic(true);
          link_up_reg <= pkg_toStdLogic(true);
        else
          if when_bisssniffer_l102 = '1' then
            biss_frame <= pkg_toStdLogic(false);
          end if;
        end if;
      end if;
      if reset = '1' then
        data_count <= pkg_unsigned("00000000");
        data_valid <= pkg_toStdLogic(false);
        nError_valid <= pkg_toStdLogic(false);
        crc_valid <= pkg_toStdLogic(false);
      else
        if when_bisssniffer_l121 = '1' then
          if serial_clock_rise = '1' then
            data_count <= (data_count + pkg_unsigned("00000001"));
          end if;
        else
          data_count <= pkg_unsigned("00000000");
        end if;
        data_valid <= (in_range and in_data);
        nError_valid <= (in_range and in_nError);
        crc_valid <= ((in_range and (not in_data)) and (not in_nError));
      end if;
      if reset_i = '1' then
        health_biss_sniffer <= pkg_stdLogicVector("00000000000000000000000000000010");
      else
        if when_bisssniffer_l162 = '1' then
          health_biss_sniffer <= pkg_stdLogicVector("00000000000000000000000000000010");
        else
          if crc_in_inst_data_valid_o = '1' then
            if when_bisssniffer_l165 = '1' then
              health_biss_sniffer <= pkg_stdLogicVector("00000000000000000000000000000011");
            else
              if when_bisssniffer_l167 = '1' then
                health_biss_sniffer <= pkg_stdLogicVector("00000000000000000000000000000100");
              else
                if when_bisssniffer_l172 = '1' then
                  posn(0) <= pkg_extract(data_in_inst_data_o,0);
                else
                  posn(0) <= sign_bit;
                end if;
                if when_bisssniffer_l172_1 = '1' then
                  posn(1) <= pkg_extract(data_in_inst_data_o,1);
                else
                  posn(1) <= sign_bit;
                end if;
                if when_bisssniffer_l172_2 = '1' then
                  posn(2) <= pkg_extract(data_in_inst_data_o,2);
                else
                  posn(2) <= sign_bit;
                end if;
                if when_bisssniffer_l172_3 = '1' then
                  posn(3) <= pkg_extract(data_in_inst_data_o,3);
                else
                  posn(3) <= sign_bit;
                end if;
                if when_bisssniffer_l172_4 = '1' then
                  posn(4) <= pkg_extract(data_in_inst_data_o,4);
                else
                  posn(4) <= sign_bit;
                end if;
                if when_bisssniffer_l172_5 = '1' then
                  posn(5) <= pkg_extract(data_in_inst_data_o,5);
                else
                  posn(5) <= sign_bit;
                end if;
                if when_bisssniffer_l172_6 = '1' then
                  posn(6) <= pkg_extract(data_in_inst_data_o,6);
                else
                  posn(6) <= sign_bit;
                end if;
                if when_bisssniffer_l172_7 = '1' then
                  posn(7) <= pkg_extract(data_in_inst_data_o,7);
                else
                  posn(7) <= sign_bit;
                end if;
                if when_bisssniffer_l172_8 = '1' then
                  posn(8) <= pkg_extract(data_in_inst_data_o,8);
                else
                  posn(8) <= sign_bit;
                end if;
                if when_bisssniffer_l172_9 = '1' then
                  posn(9) <= pkg_extract(data_in_inst_data_o,9);
                else
                  posn(9) <= sign_bit;
                end if;
                if when_bisssniffer_l172_10 = '1' then
                  posn(10) <= pkg_extract(data_in_inst_data_o,10);
                else
                  posn(10) <= sign_bit;
                end if;
                if when_bisssniffer_l172_11 = '1' then
                  posn(11) <= pkg_extract(data_in_inst_data_o,11);
                else
                  posn(11) <= sign_bit;
                end if;
                if when_bisssniffer_l172_12 = '1' then
                  posn(12) <= pkg_extract(data_in_inst_data_o,12);
                else
                  posn(12) <= sign_bit;
                end if;
                if when_bisssniffer_l172_13 = '1' then
                  posn(13) <= pkg_extract(data_in_inst_data_o,13);
                else
                  posn(13) <= sign_bit;
                end if;
                if when_bisssniffer_l172_14 = '1' then
                  posn(14) <= pkg_extract(data_in_inst_data_o,14);
                else
                  posn(14) <= sign_bit;
                end if;
                if when_bisssniffer_l172_15 = '1' then
                  posn(15) <= pkg_extract(data_in_inst_data_o,15);
                else
                  posn(15) <= sign_bit;
                end if;
                if when_bisssniffer_l172_16 = '1' then
                  posn(16) <= pkg_extract(data_in_inst_data_o,16);
                else
                  posn(16) <= sign_bit;
                end if;
                if when_bisssniffer_l172_17 = '1' then
                  posn(17) <= pkg_extract(data_in_inst_data_o,17);
                else
                  posn(17) <= sign_bit;
                end if;
                if when_bisssniffer_l172_18 = '1' then
                  posn(18) <= pkg_extract(data_in_inst_data_o,18);
                else
                  posn(18) <= sign_bit;
                end if;
                if when_bisssniffer_l172_19 = '1' then
                  posn(19) <= pkg_extract(data_in_inst_data_o,19);
                else
                  posn(19) <= sign_bit;
                end if;
                if when_bisssniffer_l172_20 = '1' then
                  posn(20) <= pkg_extract(data_in_inst_data_o,20);
                else
                  posn(20) <= sign_bit;
                end if;
                if when_bisssniffer_l172_21 = '1' then
                  posn(21) <= pkg_extract(data_in_inst_data_o,21);
                else
                  posn(21) <= sign_bit;
                end if;
                if when_bisssniffer_l172_22 = '1' then
                  posn(22) <= pkg_extract(data_in_inst_data_o,22);
                else
                  posn(22) <= sign_bit;
                end if;
                if when_bisssniffer_l172_23 = '1' then
                  posn(23) <= pkg_extract(data_in_inst_data_o,23);
                else
                  posn(23) <= sign_bit;
                end if;
                if when_bisssniffer_l172_24 = '1' then
                  posn(24) <= pkg_extract(data_in_inst_data_o,24);
                else
                  posn(24) <= sign_bit;
                end if;
                if when_bisssniffer_l172_25 = '1' then
                  posn(25) <= pkg_extract(data_in_inst_data_o,25);
                else
                  posn(25) <= sign_bit;
                end if;
                if when_bisssniffer_l172_26 = '1' then
                  posn(26) <= pkg_extract(data_in_inst_data_o,26);
                else
                  posn(26) <= sign_bit;
                end if;
                if when_bisssniffer_l172_27 = '1' then
                  posn(27) <= pkg_extract(data_in_inst_data_o,27);
                else
                  posn(27) <= sign_bit;
                end if;
                if when_bisssniffer_l172_28 = '1' then
                  posn(28) <= pkg_extract(data_in_inst_data_o,28);
                else
                  posn(28) <= sign_bit;
                end if;
                if when_bisssniffer_l172_29 = '1' then
                  posn(29) <= pkg_extract(data_in_inst_data_o,29);
                else
                  posn(29) <= sign_bit;
                end if;
                if when_bisssniffer_l172_30 = '1' then
                  posn(30) <= pkg_extract(data_in_inst_data_o,30);
                else
                  posn(30) <= sign_bit;
                end if;
                if when_bisssniffer_l172_31 = '1' then
                  posn(31) <= pkg_extract(data_in_inst_data_o,31);
                else
                  posn(31) <= sign_bit;
                end if;
                health_biss_sniffer <= pkg_stdLogicVector("00000000000000000000000000000000");
              end if;
            end if;
          end if;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity endat_master is
  port(
    reset_i : in std_logic;
    BITS : in std_logic_vector(5 downto 0);
    CLK_PERIOD : in std_logic_vector(31 downto 0);
    FRAME_PERIOD : in std_logic_vector(31 downto 0);
    DELAY_COMP : in std_logic_vector(15 downto 0);
    link_up_o : out std_logic;
    health_o : out std_logic_vector(31 downto 0);
    endat_sck_o : out std_logic;
    endat_dat_i : in std_logic;
    endat_dat_o : out std_logic;
    endat_dat_oe_o : out std_logic;
    posn_o : out std_logic_vector(31 downto 0);
    posn_valid_o : out std_logic;
    clk_i : in std_logic
  );

end endat_master;

architecture arch of endat_master is
  signal endat_crc_inst_reset_i : std_logic;
  signal frame_presc_pulse_o : std_logic;
  signal endat_crc_inst_crc_o : std_logic_vector(4 downto 0);

  signal MODE_COMMAND : std_logic_vector(5 downto 0);
  signal HEALTH_OK : std_logic_vector(31 downto 0);
  signal HEALTH_TIMEOUT : std_logic_vector(31 downto 0);
  signal HEALTH_CRC : std_logic_vector(31 downto 0);
  signal HEALTH_ERROR_BIT : std_logic_vector(31 downto 0);
  signal state : endat_master_state_t;
  signal frame_pulse : std_logic;
  signal frame_pending : std_logic;
  signal run : std_logic;
  signal sck : std_logic;
  signal sck_rise : std_logic;
  signal sck_fall : std_logic;
  signal half_period : unsigned(30 downto 0);
  signal configured : std_logic := pkg_toStdLogic(false);
  signal half_cnt : unsigned(30 downto 0);
  signal start_gap : std_logic;
  signal sample_pend : std_logic;
  signal sample_cnt : unsigned(15 downto 0);
  signal sample : std_logic;
  signal bits_lat : unsigned(5 downto 0);
  signal bit_cnt : unsigned(7 downto 0);
  signal mode_sr : std_logic_vector(5 downto 0);
  signal dat_oe : std_logic;
  signal tcal_cnt : unsigned(16 downto 0);
  signal err_bit : std_logic;
  signal posn_sr : std_logic_vector(31 downto 0);
  signal crc_rx : std_logic_vector(4 downto 0);
  signal crc_reset : std_logic;
  signal crc_bit : std_logic;
  signal crc_strb : std_logic;
  signal crc_calc : std_logic_vector(4 downto 0);
  signal when_endatmaster_l120 : std_logic;
  signal when_endatmaster_l125 : std_logic;
  signal when_endatmaster_l124 : std_logic;
  signal when_endatmaster_l133 : std_logic;
  signal when_endatmaster_l146 : std_logic;
  signal when_endatmaster_l153 : std_logic;
  signal when_endatmaster_l196 : std_logic;
  signal when_endatmaster_l212 : std_logic;
  signal when_endatmaster_l225 : std_logic;
  signal when_endatmaster_l245 : std_logic;
  signal when_endatmaster_l247 : std_logic;
  signal when_endatmaster_l258 : std_logic;
  signal when_endatmaster_l260 : std_logic;
  signal when_endatmaster_l281 : std_logic;
  signal when_endatmaster_l286 : std_logic;
  signal when_endatmaster_l298 : std_logic;
  signal when_endatmaster_l306 : std_logic;
  signal when_endatmaster_l309 : std_logic;
begin
  frame_presc : entity work.prescaler
    port map ( 
      reset_i => reset_i,
      PERIOD => FRAME_PERIOD,
      pulse_o => frame_presc_pulse_o,
      clk_i => clk_i 
    );
  endat_crc_inst : entity work.endat_crc
    port map ( 
      reset_i => endat_crc_inst_reset_i,
      bitval_i => crc_bit,
      bitstrb_i => crc_strb,
      crc_o => endat_crc_inst_crc_o,
      clk_i => clk_i 
    );
  MODE_COMMAND <= pkg_stdLogicVector("000111");
  HEALTH_OK <= pkg_stdLogicVector("00000000000000000000000000000000");
  HEALTH_TIMEOUT <= pkg_stdLogicVector("00000000000000000000000000000010");
  HEALTH_CRC <= pkg_stdLogicVector("00000000000000000000000000000011");
  HEALTH_ERROR_BIT <= pkg_stdLogicVector("00000000000000000000000000000100");
  endat_sck_o <= sck;
  endat_dat_o <= pkg_extract(mode_sr,5);
  endat_dat_oe_o <= dat_oe;
  frame_pulse <= frame_presc_pulse_o;
  half_period <= unsigned(pkg_extract(CLK_PERIOD,31,1));
  when_endatmaster_l120 <= ((reset_i or (not run)) or (not configured));
  when_endatmaster_l125 <= pkg_toStdLogic(half_cnt = pkg_unsigned("0000000000000000000000011111001"));
  when_endatmaster_l124 <= (start_gap and (not sck));
  when_endatmaster_l133 <= pkg_toStdLogic(half_cnt = (half_period - pkg_unsigned("0000000000000000000000000000001")));
  when_endatmaster_l146 <= (reset_i or (not run));
  when_endatmaster_l153 <= pkg_toStdLogic(sample_cnt = pkg_unsigned("0000000000000000"));
  when_endatmaster_l196 <= ((frame_pending and (not endat_dat_i)) and configured);
  when_endatmaster_l212 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000001"));
  when_endatmaster_l225 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000101"));
  when_endatmaster_l245 <= (sample and (not endat_dat_i));
  when_endatmaster_l247 <= pkg_toStdLogic(tcal_cnt = pkg_unsigned("11110100001000111"));
  when_endatmaster_l258 <= (sample and endat_dat_i);
  when_endatmaster_l260 <= pkg_toStdLogic(tcal_cnt = pkg_unsigned("11110100001000111"));
  when_endatmaster_l281 <= pkg_toStdLogic(bit_cnt < pkg_unsigned("00100000"));
  when_endatmaster_l286 <= pkg_toStdLogic(bit_cnt = pkg_resize((bits_lat - pkg_unsigned("000001")),8));
  when_endatmaster_l298 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000100"));
  when_endatmaster_l306 <= pkg_toStdLogic(crc_rx /= crc_calc);
  when_endatmaster_l309 <= (pkg_toStdLogic(false) and pkg_toStdLogic(err_bit = pkg_toStdLogic(false)));
  endat_crc_inst_reset_i <= (reset_i or crc_reset);
  crc_calc <= endat_crc_inst_crc_o;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      configured <= (pkg_toStdLogic(std_logic_vector(half_period) /= pkg_stdLogicVector("0000000000000000000000000000000")) and pkg_toStdLogic(BITS /= pkg_stdLogicVector("000000")));
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      sck_rise <= pkg_toStdLogic(false);
      sck_fall <= pkg_toStdLogic(false);
      if when_endatmaster_l120 = '1' then
        sck <= pkg_toStdLogic(true);
        half_cnt <= pkg_unsigned("0000000000000000000000000000000");
        start_gap <= pkg_toStdLogic(true);
      else
        if when_endatmaster_l124 = '1' then
          if when_endatmaster_l125 = '1' then
            half_cnt <= pkg_unsigned("0000000000000000000000000000000");
            sck <= pkg_toStdLogic(true);
            sck_rise <= pkg_toStdLogic(true);
            start_gap <= pkg_toStdLogic(false);
          else
            half_cnt <= (half_cnt + pkg_unsigned("0000000000000000000000000000001"));
          end if;
        else
          if when_endatmaster_l133 = '1' then
            half_cnt <= pkg_unsigned("0000000000000000000000000000000");
            sck <= (not sck);
            sck_fall <= sck;
            sck_rise <= (not sck);
          else
            half_cnt <= (half_cnt + pkg_unsigned("0000000000000000000000000000001"));
          end if;
        end if;
      end if;
      sample <= pkg_toStdLogic(false);
      if when_endatmaster_l146 = '1' then
        sample_pend <= pkg_toStdLogic(false);
        sample_cnt <= pkg_unsigned("0000000000000000");
      else
        if sck_fall = '1' then
          sample_pend <= pkg_toStdLogic(true);
          sample_cnt <= unsigned(DELAY_COMP);
        else
          if sample_pend = '1' then
            if when_endatmaster_l153 = '1' then
              sample <= pkg_toStdLogic(true);
              sample_pend <= pkg_toStdLogic(false);
            else
              sample_cnt <= (sample_cnt - pkg_unsigned("0000000000000001"));
            end if;
          end if;
        end if;
      end if;
      if reset_i = '1' then
        state <= pkg_enum.STATE_IDLE;
        frame_pending <= pkg_toStdLogic(false);
        run <= pkg_toStdLogic(false);
        dat_oe <= pkg_toStdLogic(false);
        crc_reset <= pkg_toStdLogic(false);
        crc_strb <= pkg_toStdLogic(false);
        posn_valid_o <= pkg_toStdLogic(false);
        posn_o <= pkg_stdLogicVector("00000000000000000000000000000000");
        link_up_o <= pkg_toStdLogic(false);
        health_o <= HEALTH_TIMEOUT;
      else
        crc_reset <= pkg_toStdLogic(false);
        crc_strb <= pkg_toStdLogic(false);
        crc_bit <= endat_dat_i;
        posn_valid_o <= pkg_toStdLogic(false);
        if frame_pulse = '1' then
          if frame_pending = '1' then
            link_up_o <= pkg_toStdLogic(false);
            health_o <= HEALTH_TIMEOUT;
          end if;
          frame_pending <= pkg_toStdLogic(true);
        end if;
        case state is
          when pkg_enum.STATE_IDLE =>
            run <= pkg_toStdLogic(false);
            dat_oe <= pkg_toStdLogic(false);
            if when_endatmaster_l196 = '1' then
              frame_pending <= pkg_toStdLogic(false);
              run <= pkg_toStdLogic(true);
              crc_reset <= pkg_toStdLogic(true);
              bit_cnt <= pkg_unsigned("00000000");
              posn_sr <= pkg_stdLogicVector("00000000000000000000000000000000");
              bits_lat <= unsigned(BITS);
              mode_sr <= MODE_COMMAND;
              state <= pkg_enum.STATE_LATCH;
            end if;
          when pkg_enum.STATE_LATCH =>
            if sck_rise = '1' then
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatmaster_l212 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                dat_oe <= pkg_toStdLogic(true);
                state <= pkg_enum.STATE_MODE;
              end if;
            end if;
          when pkg_enum.STATE_MODE =>
            if sck_rise = '1' then
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              mode_sr <= pkg_cat(pkg_extract(mode_sr,4,0),pkg_toStdLogicVector(pkg_toStdLogic(false)));
              if when_endatmaster_l225 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                dat_oe <= pkg_toStdLogic(false);
                tcal_cnt <= pkg_unsigned("00000000000000000");
                state <= pkg_enum.STATE_TURNAROUND1;
              end if;
            end if;
          when pkg_enum.STATE_TURNAROUND1 =>
            if sample = '1' then
              state <= pkg_enum.STATE_TURNAROUND2;
            end if;
          when pkg_enum.STATE_TURNAROUND2 =>
            tcal_cnt <= (tcal_cnt + pkg_unsigned("00000000000000001"));
            if when_endatmaster_l245 = '1' then
              state <= pkg_enum.STATE_TCAL;
            else
              if when_endatmaster_l247 = '1' then
                run <= pkg_toStdLogic(false);
                link_up_o <= pkg_toStdLogic(false);
                health_o <= HEALTH_TIMEOUT;
                state <= pkg_enum.STATE_IDLE;
              end if;
            end if;
          when pkg_enum.STATE_TCAL =>
            tcal_cnt <= (tcal_cnt + pkg_unsigned("00000000000000001"));
            if when_endatmaster_l258 = '1' then
              state <= pkg_enum.STATE_ERRBIT;
            else
              if when_endatmaster_l260 = '1' then
                run <= pkg_toStdLogic(false);
                link_up_o <= pkg_toStdLogic(false);
                health_o <= HEALTH_TIMEOUT;
                state <= pkg_enum.STATE_IDLE;
              end if;
            end if;
          when pkg_enum.STATE_ERRBIT =>
            if sample = '1' then
              crc_strb <= pkg_toStdLogic(true);
              err_bit <= endat_dat_i;
              state <= pkg_enum.STATE_POSN;
            end if;
          when pkg_enum.STATE_POSN =>
            if sample = '1' then
              crc_strb <= pkg_toStdLogic(true);
              if when_endatmaster_l281 = '1' then
                posn_sr(to_integer(pkg_extract(bit_cnt,4,0))) <= endat_dat_i;
              end if;
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatmaster_l286 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                state <= pkg_enum.STATE_CRC;
              end if;
            end if;
          when pkg_enum.STATE_CRC =>
            if sample = '1' then
              crc_rx <= pkg_cat(pkg_extract(crc_rx,3,0),pkg_toStdLogicVector(endat_dat_i));
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatmaster_l298 = '1' then
                run <= pkg_toStdLogic(false);
                state <= pkg_enum.STATE_RESULT;
              end if;
            end if;
          when others =>
            if when_endatmaster_l306 = '1' then
              link_up_o <= pkg_toStdLogic(false);
              health_o <= HEALTH_CRC;
            else
              if when_endatmaster_l309 = '1' then
                link_up_o <= pkg_toStdLogic(false);
                health_o <= HEALTH_ERROR_BIT;
              else
                posn_o <= posn_sr;
                posn_valid_o <= pkg_toStdLogic(true);
                link_up_o <= pkg_toStdLogic(true);
                health_o <= HEALTH_OK;
              end if;
            end if;
            state <= pkg_enum.STATE_IDLE;
        end case;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity endat_sniffer is
  port(
    reset_i : in std_logic;
    BITS : in std_logic_vector(5 downto 0);
    link_up_o : out std_logic;
    health_o : out std_logic_vector(31 downto 0);
    endat_sck_i : in std_logic;
    endat_dat_i : in std_logic;
    posn_o : out std_logic_vector(31 downto 0);
    posn_valid_o : out std_logic;
    clk_i : in std_logic
  );

end endat_sniffer;

architecture arch of endat_sniffer is
  signal endat_crc_inst_reset_i : std_logic;
  signal endat_crc_inst_crc_o : std_logic_vector(4 downto 0);

  signal MODE_COMMAND : std_logic_vector(5 downto 0);
  signal HEALTH_OK : std_logic_vector(31 downto 0);
  signal HEALTH_TIMEOUT : std_logic_vector(31 downto 0);
  signal HEALTH_CRC : std_logic_vector(31 downto 0);
  signal HEALTH_ERROR_BIT : std_logic_vector(31 downto 0);
  signal state : endat_sniffer_state_t;
  signal sck_d1 : std_logic;
  signal sck_d2 : std_logic;
  signal dat_d1 : std_logic;
  signal sck_fall : std_logic;
  signal fall_cnt : unsigned(31 downto 0);
  signal period : unsigned(31 downto 0);
  signal period_valid : std_logic := pkg_toStdLogic(false);
  signal clock_stopped : std_logic;
  signal timeout_cnt : unsigned(24 downto 0) := pkg_unsigned("0000000000000000000000000");
  signal bits_lat : unsigned(5 downto 0);
  signal bit_cnt : unsigned(7 downto 0);
  signal mode_sr : std_logic_vector(5 downto 0);
  signal err_bit : std_logic;
  signal posn_sr : std_logic_vector(31 downto 0);
  signal crc_rx : std_logic_vector(4 downto 0);
  signal crc_reset : std_logic;
  signal crc_bit : std_logic;
  signal crc_strb : std_logic;
  signal crc_calc : std_logic_vector(4 downto 0);
  signal configured : std_logic := pkg_toStdLogic(false);
  signal when_endatsniffer_l104 : std_logic;
  signal when_endatsniffer_l106 : std_logic;
  signal when_endatsniffer_l136 : std_logic;
  signal when_endatsniffer_l143 : std_logic;
  signal when_endatsniffer_l165 : std_logic;
  signal when_endatsniffer_l167 : std_logic;
  signal when_endatsniffer_l193 : std_logic;
  signal when_endatsniffer_l200 : std_logic;
  signal when_endatsniffer_l218 : std_logic;
  signal when_endatsniffer_l223 : std_logic;
  signal when_endatsniffer_l235 : std_logic;
  signal when_endatsniffer_l243 : std_logic;
  signal when_endatsniffer_l246 : std_logic;
  signal when_endatsniffer_l264 : std_logic;
begin
  endat_crc_inst : entity work.endat_crc
    port map ( 
      reset_i => endat_crc_inst_reset_i,
      bitval_i => crc_bit,
      bitstrb_i => crc_strb,
      crc_o => endat_crc_inst_crc_o,
      clk_i => clk_i 
    );
  MODE_COMMAND <= pkg_stdLogicVector("000111");
  HEALTH_OK <= pkg_stdLogicVector("00000000000000000000000000000000");
  HEALTH_TIMEOUT <= pkg_stdLogicVector("00000000000000000000000000000010");
  HEALTH_CRC <= pkg_stdLogicVector("00000000000000000000000000000011");
  HEALTH_ERROR_BIT <= pkg_stdLogicVector("00000000000000000000000000000100");
  sck_fall <= (sck_d2 and (not sck_d1));
  when_endatsniffer_l104 <= (reset_i or sck_fall);
  when_endatsniffer_l106 <= (not pkg_toStdLogic(std_logic_vector(fall_cnt) = pkg_stdLogicVector("11111111111111111111111111111111")));
  clock_stopped <= (period_valid and pkg_toStdLogic(period <= pkg_resize(pkg_extract(fall_cnt,31,1),32)));
  when_endatsniffer_l136 <= (sck_fall and configured);
  when_endatsniffer_l143 <= pkg_toStdLogic(timeout_cnt = pkg_unsigned("1011111010111100000111111"));
  when_endatsniffer_l165 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000101"));
  when_endatsniffer_l167 <= pkg_toStdLogic(pkg_cat(pkg_extract(mode_sr,4,0),pkg_toStdLogicVector(dat_d1)) = MODE_COMMAND);
  when_endatsniffer_l193 <= (sck_fall and (not dat_d1));
  when_endatsniffer_l200 <= (sck_fall and dat_d1);
  when_endatsniffer_l218 <= pkg_toStdLogic(bit_cnt < pkg_unsigned("00100000"));
  when_endatsniffer_l223 <= pkg_toStdLogic(bit_cnt = pkg_resize((bits_lat - pkg_unsigned("000001")),8));
  when_endatsniffer_l235 <= pkg_toStdLogic(bit_cnt = pkg_unsigned("00000100"));
  when_endatsniffer_l243 <= pkg_toStdLogic(crc_rx /= crc_calc);
  when_endatsniffer_l246 <= (pkg_toStdLogic(false) and pkg_toStdLogic(err_bit = pkg_toStdLogic(false)));
  when_endatsniffer_l264 <= (((clock_stopped and pkg_toStdLogic(state /= pkg_enum.STATE_IDLE)) and pkg_toStdLogic(state /= pkg_enum.STATE_SKIP)) and pkg_toStdLogic(state /= pkg_enum.STATE_RESULT));
  endat_crc_inst_reset_i <= (reset_i or crc_reset);
  crc_calc <= endat_crc_inst_crc_o;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      configured <= pkg_toStdLogic(BITS /= pkg_stdLogicVector("000000"));
      if reset_i = '1' then
        period_valid <= pkg_toStdLogic(false);
        timeout_cnt <= pkg_unsigned("0000000000000000000000000");
      else
        case state is
          when pkg_enum.STATE_IDLE =>
            period_valid <= pkg_toStdLogic(false);
            if when_endatsniffer_l143 = '0' then
              timeout_cnt <= (timeout_cnt + pkg_unsigned("0000000000000000000000001"));
            end if;
          when pkg_enum.STATE_GAP =>
            if sck_fall = '1' then
              period_valid <= pkg_toStdLogic(true);
            end if;
          when pkg_enum.STATE_MODE =>
          when pkg_enum.STATE_SKIP =>
          when pkg_enum.STATE_TURNAROUND1 =>
          when pkg_enum.STATE_TURNAROUND2 =>
          when pkg_enum.STATE_TCAL =>
          when pkg_enum.STATE_ERRBIT =>
          when pkg_enum.STATE_POSN =>
          when pkg_enum.STATE_CRC =>
          when others =>
            timeout_cnt <= pkg_unsigned("0000000000000000000000000");
        end case;
        if when_endatsniffer_l264 = '1' then
          timeout_cnt <= pkg_unsigned("0000000000000000000000000");
        end if;
      end if;
    end if;
  end process;

  process(clk_i)
  begin
    if rising_edge(clk_i) then
      sck_d1 <= endat_sck_i;
      sck_d2 <= sck_d1;
      dat_d1 <= endat_dat_i;
      if when_endatsniffer_l104 = '1' then
        fall_cnt <= pkg_unsigned("00000000000000000000000000000001");
      else
        if when_endatsniffer_l106 = '1' then
          fall_cnt <= (fall_cnt + pkg_unsigned("00000000000000000000000000000001"));
        end if;
      end if;
      if reset_i = '1' then
        state <= pkg_enum.STATE_IDLE;
        crc_reset <= pkg_toStdLogic(false);
        crc_strb <= pkg_toStdLogic(false);
        posn_valid_o <= pkg_toStdLogic(false);
        posn_o <= pkg_stdLogicVector("00000000000000000000000000000000");
        link_up_o <= pkg_toStdLogic(false);
        health_o <= HEALTH_TIMEOUT;
      else
        crc_reset <= pkg_toStdLogic(false);
        crc_strb <= pkg_toStdLogic(false);
        crc_bit <= dat_d1;
        posn_valid_o <= pkg_toStdLogic(false);
        case state is
          when pkg_enum.STATE_IDLE =>
            if when_endatsniffer_l136 = '1' then
              crc_reset <= pkg_toStdLogic(true);
              bit_cnt <= pkg_unsigned("00000000");
              posn_sr <= pkg_stdLogicVector("00000000000000000000000000000000");
              bits_lat <= unsigned(BITS);
              state <= pkg_enum.STATE_GAP;
            end if;
            if when_endatsniffer_l143 = '1' then
              link_up_o <= pkg_toStdLogic(false);
              health_o <= HEALTH_TIMEOUT;
            end if;
          when pkg_enum.STATE_GAP =>
            if sck_fall = '1' then
              period <= fall_cnt;
              state <= pkg_enum.STATE_MODE;
            end if;
          when pkg_enum.STATE_MODE =>
            if sck_fall = '1' then
              period <= fall_cnt;
              mode_sr <= pkg_cat(pkg_extract(mode_sr,4,0),pkg_toStdLogicVector(dat_d1));
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatsniffer_l165 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                if when_endatsniffer_l167 = '1' then
                  state <= pkg_enum.STATE_TURNAROUND1;
                else
                  state <= pkg_enum.STATE_SKIP;
                end if;
              end if;
            end if;
          when pkg_enum.STATE_SKIP =>
            if clock_stopped = '1' then
              state <= pkg_enum.STATE_IDLE;
            end if;
          when pkg_enum.STATE_TURNAROUND1 =>
            if sck_fall = '1' then
              state <= pkg_enum.STATE_TURNAROUND2;
            end if;
          when pkg_enum.STATE_TURNAROUND2 =>
            if when_endatsniffer_l193 = '1' then
              state <= pkg_enum.STATE_TCAL;
            end if;
          when pkg_enum.STATE_TCAL =>
            if when_endatsniffer_l200 = '1' then
              state <= pkg_enum.STATE_ERRBIT;
            end if;
          when pkg_enum.STATE_ERRBIT =>
            if sck_fall = '1' then
              crc_strb <= pkg_toStdLogic(true);
              err_bit <= dat_d1;
              state <= pkg_enum.STATE_POSN;
            end if;
          when pkg_enum.STATE_POSN =>
            if sck_fall = '1' then
              crc_strb <= pkg_toStdLogic(true);
              if when_endatsniffer_l218 = '1' then
                posn_sr(to_integer(pkg_extract(bit_cnt,4,0))) <= dat_d1;
              end if;
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatsniffer_l223 = '1' then
                bit_cnt <= pkg_unsigned("00000000");
                state <= pkg_enum.STATE_CRC;
              end if;
            end if;
          when pkg_enum.STATE_CRC =>
            if sck_fall = '1' then
              crc_rx <= pkg_cat(pkg_extract(crc_rx,3,0),pkg_toStdLogicVector(dat_d1));
              bit_cnt <= (bit_cnt + pkg_unsigned("00000001"));
              if when_endatsniffer_l235 = '1' then
                state <= pkg_enum.STATE_RESULT;
              end if;
            end if;
          when others =>
            if when_endatsniffer_l243 = '1' then
              link_up_o <= pkg_toStdLogic(false);
              health_o <= HEALTH_CRC;
            else
              if when_endatsniffer_l246 = '1' then
                link_up_o <= pkg_toStdLogic(false);
                health_o <= HEALTH_ERROR_BIT;
              else
                posn_o <= posn_sr;
                posn_valid_o <= pkg_toStdLogic(true);
                link_up_o <= pkg_toStdLogic(true);
                health_o <= HEALTH_OK;
              end if;
            end if;
            state <= pkg_enum.STATE_IDLE;
        end case;
        if when_endatsniffer_l264 = '1' then
          link_up_o <= pkg_toStdLogic(false);
          health_o <= HEALTH_TIMEOUT;
          state <= pkg_enum.STATE_IDLE;
        end if;
      end if;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity iobuf_registered is
  port(
    I : in std_logic;
    O : out std_logic;
    T : in std_logic;
    IO : inout std_logic;
    clk_i : in std_logic
  );

end iobuf_registered;

architecture arch of iobuf_registered is
  signal IOBUF_inst_O : std_logic;

  component IOBUF is
    port( 
      I : in std_logic;
      O : out std_logic;
      T : in std_logic;
      IO : inout std_logic 
    );
  end component;
  

  signal opad : std_logic;
  signal O_1 : std_logic;
  signal ipad : std_logic;
begin
  IOBUF_inst : IOBUF
    port map ( 
      I => ipad,
      O => IOBUF_inst_O,
      T => T,
      IO => IO 
    );
  O <= O_1;
  opad <= IOBUF_inst_O;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      O_1 <= opad;
      ipad <= I;
    end if;
  end process;

end arch;


--iobuf_registered_1 replaced by iobuf_registered


--iobuf_registered_2 replaced by iobuf_registered

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity delay_filter is
  port(
    reset_i : in std_logic;
    pulse_i : in std_logic;
    filt_o : out std_logic;
    clk_i : in std_logic
  );

end delay_filter;

architecture arch of delay_filter is
  attribute async_reg : string;

  signal pulse_buf : std_logic_vector(2 downto 0) := pkg_stdLogicVector("000");
  attribute async_reg of pulse_buf : signal is "TRUE";
  signal filt : std_logic := pkg_toStdLogic(false);
  signal jk : std_logic_vector(1 downto 0);
begin
  process(pulse_buf)
  begin
    jk(1) <= ((pkg_extract(pulse_buf,2) and pkg_extract(pulse_buf,1)) and pkg_extract(pulse_buf,0));
    jk(0) <= (not ((pkg_extract(pulse_buf,2) or pkg_extract(pulse_buf,1)) or pkg_extract(pulse_buf,0)));
  end process;

  filt_o <= filt;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      pulse_buf <= pkg_cat(pkg_extract(pulse_buf,1,0),pkg_toStdLogicVector(pulse_i));
      if reset_i = '1' then
        filt <= pkg_toStdLogic(false);
      else
        case jk is
          when "00" =>
            filt <= filt;
          when "01" =>
            filt <= pkg_toStdLogic(false);
          when "10" =>
            filt <= pkg_toStdLogic(true);
          when others =>
            filt <= (not filt);
        end case;
      end if;
    end if;
  end process;

end arch;


--delay_filter_1 replaced by delay_filter


--delay_filter_2 replaced by delay_filter


--delay_filter_3 replaced by delay_filter


--iobuf_registered_3 replaced by iobuf_registered


--iobuf_registered_4 replaced by iobuf_registered


--iobuf_registered_5 replaced by iobuf_registered


--delay_filter_4 replaced by delay_filter


--delay_filter_5 replaced by delay_filter


--delay_line_13 replaced by delay_line


--bitmux_6 replaced by bitmux


--bitmux_7 replaced by bitmux


--bitmux_8 replaced by bitmux


--bitmux_9 replaced by bitmux


--bitmux_10 replaced by bitmux


--posmux_1 replaced by posmux


--delay_line_15 replaced by delay_line


--bitmux_11 replaced by bitmux


--qenc_1 replaced by qenc


--ssi_slave_1 replaced by ssi_slave


--biss_slave_1 replaced by biss_slave


--endat_slave_1 replaced by endat_slave


--qdec_1 replaced by qdec


--ssi_master_1 replaced by ssi_master


--ssi_sniffer_1 replaced by ssi_sniffer


--ssi_error_detect_1 replaced by ssi_error_detect


--biss_master_1 replaced by biss_master


--biss_sniffer_1 replaced by biss_sniffer


--endat_master_1 replaced by endat_master


--endat_sniffer_1 replaced by endat_sniffer


--iobuf_registered_6 replaced by iobuf_registered


--iobuf_registered_7 replaced by iobuf_registered


--iobuf_registered_8 replaced by iobuf_registered


--delay_filter_6 replaced by delay_filter


--delay_filter_7 replaced by delay_filter


--delay_filter_8 replaced by delay_filter


--delay_filter_9 replaced by delay_filter


--iobuf_registered_9 replaced by iobuf_registered


--iobuf_registered_10 replaced by iobuf_registered


--iobuf_registered_11 replaced by iobuf_registered


--delay_filter_10 replaced by delay_filter


--delay_filter_11 replaced by delay_filter


--delay_line_21 replaced by delay_line


--bitmux_12 replaced by bitmux


--bitmux_13 replaced by bitmux


--bitmux_14 replaced by bitmux


--bitmux_15 replaced by bitmux


--bitmux_16 replaced by bitmux


--posmux_2 replaced by posmux


--delay_line_23 replaced by delay_line


--bitmux_17 replaced by bitmux


--qenc_2 replaced by qenc


--ssi_slave_2 replaced by ssi_slave


--biss_slave_2 replaced by biss_slave


--endat_slave_2 replaced by endat_slave


--qdec_2 replaced by qdec


--ssi_master_2 replaced by ssi_master


--ssi_sniffer_2 replaced by ssi_sniffer


--ssi_error_detect_2 replaced by ssi_error_detect


--biss_master_2 replaced by biss_master


--biss_sniffer_2 replaced by biss_sniffer


--endat_master_2 replaced by endat_master


--endat_sniffer_2 replaced by endat_sniffer


--iobuf_registered_12 replaced by iobuf_registered


--iobuf_registered_13 replaced by iobuf_registered


--iobuf_registered_14 replaced by iobuf_registered


--delay_filter_12 replaced by delay_filter


--delay_filter_13 replaced by delay_filter


--delay_filter_14 replaced by delay_filter


--delay_filter_15 replaced by delay_filter


--iobuf_registered_15 replaced by iobuf_registered


--iobuf_registered_16 replaced by iobuf_registered


--iobuf_registered_17 replaced by iobuf_registered


--delay_filter_16 replaced by delay_filter


--delay_filter_17 replaced by delay_filter


--delay_line_29 replaced by delay_line


--bitmux_18 replaced by bitmux


--bitmux_19 replaced by bitmux


--bitmux_20 replaced by bitmux


--bitmux_21 replaced by bitmux


--bitmux_22 replaced by bitmux


--posmux_3 replaced by posmux


--delay_line_31 replaced by delay_line


--bitmux_23 replaced by bitmux


--qenc_3 replaced by qenc


--ssi_slave_3 replaced by ssi_slave


--biss_slave_3 replaced by biss_slave


--endat_slave_3 replaced by endat_slave


--qdec_3 replaced by qdec


--ssi_master_3 replaced by ssi_master


--ssi_sniffer_3 replaced by ssi_sniffer


--ssi_error_detect_3 replaced by ssi_error_detect


--biss_master_3 replaced by biss_master


--biss_sniffer_3 replaced by biss_sniffer


--endat_master_3 replaced by endat_master


--endat_sniffer_3 replaced by endat_sniffer


--iobuf_registered_18 replaced by iobuf_registered


--iobuf_registered_19 replaced by iobuf_registered


--iobuf_registered_20 replaced by iobuf_registered


--delay_filter_18 replaced by delay_filter


--delay_filter_19 replaced by delay_filter


--delay_filter_20 replaced by delay_filter


--delay_filter_21 replaced by delay_filter


--iobuf_registered_21 replaced by iobuf_registered


--iobuf_registered_22 replaced by iobuf_registered


--iobuf_registered_23 replaced by iobuf_registered


--delay_filter_22 replaced by delay_filter


--delay_filter_23 replaced by delay_filter

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity outenc_ctrl is
  port(
    reset_i : in std_logic;
    bit_bus_i : in std_logic_vector(127 downto 0);
    pos_bus_i_0 : in std_logic_vector(31 downto 0);
    pos_bus_i_1 : in std_logic_vector(31 downto 0);
    pos_bus_i_2 : in std_logic_vector(31 downto 0);
    pos_bus_i_3 : in std_logic_vector(31 downto 0);
    pos_bus_i_4 : in std_logic_vector(31 downto 0);
    pos_bus_i_5 : in std_logic_vector(31 downto 0);
    pos_bus_i_6 : in std_logic_vector(31 downto 0);
    pos_bus_i_7 : in std_logic_vector(31 downto 0);
    pos_bus_i_8 : in std_logic_vector(31 downto 0);
    pos_bus_i_9 : in std_logic_vector(31 downto 0);
    pos_bus_i_10 : in std_logic_vector(31 downto 0);
    pos_bus_i_11 : in std_logic_vector(31 downto 0);
    pos_bus_i_12 : in std_logic_vector(31 downto 0);
    pos_bus_i_13 : in std_logic_vector(31 downto 0);
    pos_bus_i_14 : in std_logic_vector(31 downto 0);
    pos_bus_i_15 : in std_logic_vector(31 downto 0);
    pos_bus_i_16 : in std_logic_vector(31 downto 0);
    pos_bus_i_17 : in std_logic_vector(31 downto 0);
    pos_bus_i_18 : in std_logic_vector(31 downto 0);
    pos_bus_i_19 : in std_logic_vector(31 downto 0);
    pos_bus_i_20 : in std_logic_vector(31 downto 0);
    pos_bus_i_21 : in std_logic_vector(31 downto 0);
    pos_bus_i_22 : in std_logic_vector(31 downto 0);
    pos_bus_i_23 : in std_logic_vector(31 downto 0);
    pos_bus_i_24 : in std_logic_vector(31 downto 0);
    pos_bus_i_25 : in std_logic_vector(31 downto 0);
    pos_bus_i_26 : in std_logic_vector(31 downto 0);
    pos_bus_i_27 : in std_logic_vector(31 downto 0);
    pos_bus_i_28 : in std_logic_vector(31 downto 0);
    pos_bus_i_29 : in std_logic_vector(31 downto 0);
    pos_bus_i_30 : in std_logic_vector(31 downto 0);
    pos_bus_i_31 : in std_logic_vector(31 downto 0);
    enable_from_bus : out std_logic;
    a_from_bus : out std_logic;
    b_from_bus : out std_logic;
    z_from_bus : out std_logic;
    data_from_bus : out std_logic;
    val_from_bus : out std_logic_vector(31 downto 0);
    GENERATOR_ERROR : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    GENERATOR_ERROR_WSTB : out std_logic := pkg_toStdLogic(false);
    PROTOCOL : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    PROTOCOL_WSTB : out std_logic := pkg_toStdLogic(false);
    ENCODING : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    ENCODING_WSTB : out std_logic := pkg_toStdLogic(false);
    BITS : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    BITS_WSTB : out std_logic := pkg_toStdLogic(false);
    QPERIOD : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    QPERIOD_WSTB : out std_logic := pkg_toStdLogic(false);
    HEALTH : in std_logic_vector(31 downto 0);
    DCARD_TYPE : in std_logic_vector(31 downto 0);
    QSTATE : in std_logic_vector(31 downto 0);
    read_strobe_i : in std_logic;
    read_address_i : in std_logic_vector(5 downto 0);
    read_data_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    read_ack_o : out std_logic;
    write_strobe_i : in std_logic;
    write_address_i : in std_logic_vector(5 downto 0);
    write_data_i : in std_logic_vector(31 downto 0);
    write_ack_o : out std_logic;
    clk_i : in std_logic
  );

end outenc_ctrl;

architecture arch of outenc_ctrl is
  signal read_ack_delay_data_i : std_logic_vector(0 downto 0);
  signal read_ack_delay_data_o : std_logic_vector(0 downto 0);
  signal bitmux_ENABLE_bit_o : std_logic;
  signal bitmux_A_bit_o : std_logic;
  signal bitmux_B_bit_o : std_logic;
  signal bitmux_Z_bit_o : std_logic;
  signal bitmux_DATA_bit_o : std_logic;
  signal posmux_VAL_posn_o : std_logic_vector(31 downto 0);

  signal enableReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14 : std_logic;
  signal enableDlyReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_1 : std_logic;
  signal aReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_2 : std_logic;
  signal aDlyReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_3 : std_logic;
  signal bReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_4 : std_logic;
  signal bDlyReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_5 : std_logic;
  signal zReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_6 : std_logic;
  signal zDlyReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_7 : std_logic;
  signal dataReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_8 : std_logic;
  signal dataDlyReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_9 : std_logic;
  signal valReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_10 : std_logic;
  signal when_inencctrl_l14_11 : std_logic;
  signal when_inencctrl_l14_12 : std_logic;
  signal when_inencctrl_l14_13 : std_logic;
  signal when_inencctrl_l14_14 : std_logic;
  signal when_inencctrl_l14_15 : std_logic;
begin
  read_ack_delay : entity work.delay_line
    port map ( 
      data_i => read_ack_delay_data_i,
      data_o => read_ack_delay_data_o,
      delay_i => pkg_stdLogicVector("00010"),
      clk_i => clk_i 
    );
  bitmux_ENABLE : entity work.bitmux
    port map ( 
      bit_bus_i => bit_bus_i,
      bit_o => bitmux_ENABLE_bit_o,
      bitmux_sel_i => enableReg,
      bit_dly_i => enableDlyReg,
      clk_i => clk_i 
    );
  bitmux_A : entity work.bitmux
    port map ( 
      bit_bus_i => bit_bus_i,
      bit_o => bitmux_A_bit_o,
      bitmux_sel_i => aReg,
      bit_dly_i => aDlyReg,
      clk_i => clk_i 
    );
  bitmux_B : entity work.bitmux
    port map ( 
      bit_bus_i => bit_bus_i,
      bit_o => bitmux_B_bit_o,
      bitmux_sel_i => bReg,
      bit_dly_i => bDlyReg,
      clk_i => clk_i 
    );
  bitmux_Z : entity work.bitmux
    port map ( 
      bit_bus_i => bit_bus_i,
      bit_o => bitmux_Z_bit_o,
      bitmux_sel_i => zReg,
      bit_dly_i => zDlyReg,
      clk_i => clk_i 
    );
  bitmux_DATA : entity work.bitmux
    port map ( 
      bit_bus_i => bit_bus_i,
      bit_o => bitmux_DATA_bit_o,
      bitmux_sel_i => dataReg,
      bit_dly_i => dataDlyReg,
      clk_i => clk_i 
    );
  posmux_VAL : entity work.posmux
    port map ( 
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      posn_o => posmux_VAL_posn_o,
      posmux_sel_i => valReg,
      clk_i => clk_i 
    );
  when_inencctrl_l14 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000000")));
  when_inencctrl_l14_1 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000001")));
  when_inencctrl_l14_2 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000011")));
  when_inencctrl_l14_3 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000100")));
  when_inencctrl_l14_4 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000101")));
  when_inencctrl_l14_5 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000110")));
  when_inencctrl_l14_6 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000111")));
  when_inencctrl_l14_7 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001000")));
  when_inencctrl_l14_8 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001001")));
  when_inencctrl_l14_9 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001010")));
  when_inencctrl_l14_10 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001111")));
  when_inencctrl_l14_11 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000010")));
  when_inencctrl_l14_12 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001011")));
  when_inencctrl_l14_13 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001100")));
  when_inencctrl_l14_14 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001101")));
  when_inencctrl_l14_15 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001110")));
  read_ack_delay_data_i <= pkg_toStdLogicVector(read_strobe_i);
  read_ack_o <= pkg_extract(read_ack_delay_data_o,0);
  write_ack_o <= pkg_toStdLogic(true);
  enable_from_bus <= bitmux_ENABLE_bit_o;
  a_from_bus <= bitmux_A_bit_o;
  b_from_bus <= bitmux_B_bit_o;
  z_from_bus <= bitmux_Z_bit_o;
  data_from_bus <= bitmux_DATA_bit_o;
  val_from_bus <= posmux_VAL_posn_o;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if when_inencctrl_l14 = '1' then
        enableReg <= write_data_i;
      end if;
      if when_inencctrl_l14_1 = '1' then
        enableDlyReg <= write_data_i;
      end if;
      if when_inencctrl_l14_2 = '1' then
        aReg <= write_data_i;
      end if;
      if when_inencctrl_l14_3 = '1' then
        aDlyReg <= write_data_i;
      end if;
      if when_inencctrl_l14_4 = '1' then
        bReg <= write_data_i;
      end if;
      if when_inencctrl_l14_5 = '1' then
        bDlyReg <= write_data_i;
      end if;
      if when_inencctrl_l14_6 = '1' then
        zReg <= write_data_i;
      end if;
      if when_inencctrl_l14_7 = '1' then
        zDlyReg <= write_data_i;
      end if;
      if when_inencctrl_l14_8 = '1' then
        dataReg <= write_data_i;
      end if;
      if when_inencctrl_l14_9 = '1' then
        dataDlyReg <= write_data_i;
      end if;
      if when_inencctrl_l14_10 = '1' then
        valReg <= write_data_i;
      end if;
      if when_inencctrl_l14_11 = '1' then
        GENERATOR_ERROR <= write_data_i;
      end if;
      GENERATOR_ERROR_WSTB <= when_inencctrl_l14_11;
      if when_inencctrl_l14_12 = '1' then
        PROTOCOL <= write_data_i;
      end if;
      PROTOCOL_WSTB <= when_inencctrl_l14_12;
      if when_inencctrl_l14_13 = '1' then
        ENCODING <= write_data_i;
      end if;
      ENCODING_WSTB <= when_inencctrl_l14_13;
      if when_inencctrl_l14_14 = '1' then
        BITS <= write_data_i;
      end if;
      BITS_WSTB <= when_inencctrl_l14_14;
      if when_inencctrl_l14_15 = '1' then
        QPERIOD <= write_data_i;
      end if;
      QPERIOD_WSTB <= when_inencctrl_l14_15;
      case read_address_i is
        when "010000" =>
          read_data_o <= HEALTH;
        when "010001" =>
          read_data_o <= DCARD_TYPE;
        when "010010" =>
          read_data_o <= QSTATE;
        when others =>
          read_data_o <= pkg_stdLogicVector("00000000000000000000000000000000");
      end case;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity inenc_ctrl is
  port(
    reset_i : in std_logic;
    bit_bus_i : in std_logic_vector(127 downto 0);
    pos_bus_i_0 : in std_logic_vector(31 downto 0);
    pos_bus_i_1 : in std_logic_vector(31 downto 0);
    pos_bus_i_2 : in std_logic_vector(31 downto 0);
    pos_bus_i_3 : in std_logic_vector(31 downto 0);
    pos_bus_i_4 : in std_logic_vector(31 downto 0);
    pos_bus_i_5 : in std_logic_vector(31 downto 0);
    pos_bus_i_6 : in std_logic_vector(31 downto 0);
    pos_bus_i_7 : in std_logic_vector(31 downto 0);
    pos_bus_i_8 : in std_logic_vector(31 downto 0);
    pos_bus_i_9 : in std_logic_vector(31 downto 0);
    pos_bus_i_10 : in std_logic_vector(31 downto 0);
    pos_bus_i_11 : in std_logic_vector(31 downto 0);
    pos_bus_i_12 : in std_logic_vector(31 downto 0);
    pos_bus_i_13 : in std_logic_vector(31 downto 0);
    pos_bus_i_14 : in std_logic_vector(31 downto 0);
    pos_bus_i_15 : in std_logic_vector(31 downto 0);
    pos_bus_i_16 : in std_logic_vector(31 downto 0);
    pos_bus_i_17 : in std_logic_vector(31 downto 0);
    pos_bus_i_18 : in std_logic_vector(31 downto 0);
    pos_bus_i_19 : in std_logic_vector(31 downto 0);
    pos_bus_i_20 : in std_logic_vector(31 downto 0);
    pos_bus_i_21 : in std_logic_vector(31 downto 0);
    pos_bus_i_22 : in std_logic_vector(31 downto 0);
    pos_bus_i_23 : in std_logic_vector(31 downto 0);
    pos_bus_i_24 : in std_logic_vector(31 downto 0);
    pos_bus_i_25 : in std_logic_vector(31 downto 0);
    pos_bus_i_26 : in std_logic_vector(31 downto 0);
    pos_bus_i_27 : in std_logic_vector(31 downto 0);
    pos_bus_i_28 : in std_logic_vector(31 downto 0);
    pos_bus_i_29 : in std_logic_vector(31 downto 0);
    pos_bus_i_30 : in std_logic_vector(31 downto 0);
    pos_bus_i_31 : in std_logic_vector(31 downto 0);
    clk_from_bus : out std_logic;
    PROTOCOL : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    PROTOCOL_WSTB : out std_logic := pkg_toStdLogic(false);
    ENCODING : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    ENCODING_WSTB : out std_logic := pkg_toStdLogic(false);
    CLK_SRC : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    CLK_SRC_WSTB : out std_logic := pkg_toStdLogic(false);
    CLK_PERIOD : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    CLK_PERIOD_WSTB : out std_logic := pkg_toStdLogic(false);
    FRAME_PERIOD : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    FRAME_PERIOD_WSTB : out std_logic := pkg_toStdLogic(false);
    DELAY_COMP : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    DELAY_COMP_WSTB : out std_logic := pkg_toStdLogic(false);
    BITS : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    BITS_WSTB : out std_logic := pkg_toStdLogic(false);
    LSB_DISCARD : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    LSB_DISCARD_WSTB : out std_logic := pkg_toStdLogic(false);
    MSB_DISCARD : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    MSB_DISCARD_WSTB : out std_logic := pkg_toStdLogic(false);
    SETP : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    SETP_WSTB : out std_logic := pkg_toStdLogic(false);
    RST_ON_Z : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    RST_ON_Z_WSTB : out std_logic := pkg_toStdLogic(false);
    HOMED : in std_logic_vector(31 downto 0);
    HEALTH : in std_logic_vector(31 downto 0);
    DCARD_TYPE : in std_logic_vector(31 downto 0);
    read_strobe_i : in std_logic;
    read_address_i : in std_logic_vector(5 downto 0);
    read_data_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    read_ack_o : out std_logic;
    write_strobe_i : in std_logic;
    write_address_i : in std_logic_vector(5 downto 0);
    write_data_i : in std_logic_vector(31 downto 0);
    write_ack_o : out std_logic;
    clk_i : in std_logic
  );

end inenc_ctrl;

architecture arch of inenc_ctrl is
  signal read_ack_delay_data_i : std_logic_vector(0 downto 0);
  signal read_ack_delay_data_o : std_logic_vector(0 downto 0);
  signal bitmux_CLK_bit_o : std_logic;

  signal clkReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14 : std_logic;
  signal clkDlyReg : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal when_inencctrl_l14_1 : std_logic;
  signal when_inencctrl_l14_2 : std_logic;
  signal when_inencctrl_l14_3 : std_logic;
  signal when_inencctrl_l14_4 : std_logic;
  signal when_inencctrl_l14_5 : std_logic;
  signal when_inencctrl_l14_6 : std_logic;
  signal when_inencctrl_l14_7 : std_logic;
  signal when_inencctrl_l14_8 : std_logic;
  signal when_inencctrl_l14_9 : std_logic;
  signal when_inencctrl_l14_10 : std_logic;
  signal when_inencctrl_l14_11 : std_logic;
  signal when_inencctrl_l14_12 : std_logic;
begin
  read_ack_delay : entity work.delay_line
    port map ( 
      data_i => read_ack_delay_data_i,
      data_o => read_ack_delay_data_o,
      delay_i => pkg_stdLogicVector("00010"),
      clk_i => clk_i 
    );
  bitmux_CLK : entity work.bitmux
    port map ( 
      bit_bus_i => bit_bus_i,
      bit_o => bitmux_CLK_bit_o,
      bitmux_sel_i => clkReg,
      bit_dly_i => clkDlyReg,
      clk_i => clk_i 
    );
  when_inencctrl_l14 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000000")));
  when_inencctrl_l14_1 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000001")));
  when_inencctrl_l14_2 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000010")));
  when_inencctrl_l14_3 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000011")));
  when_inencctrl_l14_4 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000100")));
  when_inencctrl_l14_5 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000101")));
  when_inencctrl_l14_6 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000110")));
  when_inencctrl_l14_7 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("000111")));
  when_inencctrl_l14_8 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001000")));
  when_inencctrl_l14_9 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001001")));
  when_inencctrl_l14_10 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001010")));
  when_inencctrl_l14_11 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001011")));
  when_inencctrl_l14_12 <= (write_strobe_i and pkg_toStdLogic(write_address_i = pkg_stdLogicVector("001100")));
  read_ack_delay_data_i <= pkg_toStdLogicVector(read_strobe_i);
  read_ack_o <= pkg_extract(read_ack_delay_data_o,0);
  write_ack_o <= pkg_toStdLogic(true);
  clk_from_bus <= bitmux_CLK_bit_o;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if when_inencctrl_l14 = '1' then
        clkReg <= write_data_i;
      end if;
      if when_inencctrl_l14_1 = '1' then
        clkDlyReg <= write_data_i;
      end if;
      if when_inencctrl_l14_2 = '1' then
        PROTOCOL <= write_data_i;
      end if;
      PROTOCOL_WSTB <= when_inencctrl_l14_2;
      if when_inencctrl_l14_3 = '1' then
        ENCODING <= write_data_i;
      end if;
      ENCODING_WSTB <= when_inencctrl_l14_3;
      if when_inencctrl_l14_4 = '1' then
        CLK_SRC <= write_data_i;
      end if;
      CLK_SRC_WSTB <= when_inencctrl_l14_4;
      if when_inencctrl_l14_5 = '1' then
        CLK_PERIOD <= write_data_i;
      end if;
      CLK_PERIOD_WSTB <= when_inencctrl_l14_5;
      if when_inencctrl_l14_6 = '1' then
        FRAME_PERIOD <= write_data_i;
      end if;
      FRAME_PERIOD_WSTB <= when_inencctrl_l14_6;
      if when_inencctrl_l14_7 = '1' then
        DELAY_COMP <= write_data_i;
      end if;
      DELAY_COMP_WSTB <= when_inencctrl_l14_7;
      if when_inencctrl_l14_8 = '1' then
        BITS <= write_data_i;
      end if;
      BITS_WSTB <= when_inencctrl_l14_8;
      if when_inencctrl_l14_9 = '1' then
        LSB_DISCARD <= write_data_i;
      end if;
      LSB_DISCARD_WSTB <= when_inencctrl_l14_9;
      if when_inencctrl_l14_10 = '1' then
        MSB_DISCARD <= write_data_i;
      end if;
      MSB_DISCARD_WSTB <= when_inencctrl_l14_10;
      if when_inencctrl_l14_11 = '1' then
        SETP <= write_data_i;
      end if;
      SETP_WSTB <= when_inencctrl_l14_11;
      if when_inencctrl_l14_12 = '1' then
        RST_ON_Z <= write_data_i;
      end if;
      RST_ON_Z_WSTB <= when_inencctrl_l14_12;
      case read_address_i is
        when "001101" =>
          read_data_o <= HOMED;
        when "001110" =>
          read_data_o <= HEALTH;
        when "001111" =>
          read_data_o <= DCARD_TYPE;
        when others =>
          read_data_o <= pkg_stdLogicVector("00000000000000000000000000000000");
      end case;
    end if;
  end process;

end arch;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity encoders is
  port(
    reset_i : in std_logic;
    a_ext_i : in std_logic;
    b_ext_i : in std_logic;
    z_ext_i : in std_logic;
    data_ext_i : in std_logic;
    posn_i : in std_logic_vector(31 downto 0);
    enable_i : in std_logic;
    INENC_A_o : out std_logic;
    INENC_B_o : out std_logic;
    INENC_Z_o : out std_logic;
    INENC_DATA_o : out std_logic;
    clk_out_ext_i : in std_logic;
    clk_int_o : out std_logic;
    Am0_pad_io : inout std_logic;
    Bm0_pad_io : inout std_logic;
    Zm0_pad_io : inout std_logic;
    As0_pad_io : inout std_logic;
    Bs0_pad_io : inout std_logic;
    Zs0_pad_io : inout std_logic;
    GENERATOR_ERROR_i : in std_logic;
    OUTENC_PROTOCOL_i : in std_logic_vector(2 downto 0);
    OUTENC_ENCODING_i : in std_logic_vector(1 downto 0);
    OUTENC_BITS_i : in std_logic_vector(7 downto 0);
    QPERIOD_i : in std_logic_vector(31 downto 0);
    QPERIOD_WSTB_i : in std_logic;
    OUTENC_HEALTH_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    QSTATE_o : out std_logic_vector(31 downto 0);
    DCARD_MODE_i : in std_logic_vector(31 downto 0);
    INENC_PROTOCOL_i : in std_logic_vector(2 downto 0);
    INENC_ENCODING_i : in std_logic_vector(1 downto 0);
    CLK_SRC_i : in std_logic;
    CLK_PERIOD_i : in std_logic_vector(31 downto 0);
    FRAME_PERIOD_i : in std_logic_vector(31 downto 0);
    DELAY_COMP_i : in std_logic_vector(15 downto 0);
    INENC_BITS_i : in std_logic_vector(7 downto 0);
    LSB_DISCARD_i : in std_logic_vector(4 downto 0);
    MSB_DISCARD_i : in std_logic_vector(4 downto 0);
    SETP_i : in std_logic_vector(31 downto 0);
    SETP_WSTB_i : in std_logic;
    RST_ON_Z_i : in std_logic_vector(31 downto 0);
    STATUS_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    INENC_HEALTH_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    HOMED_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    posn_o : out std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
    clk_i : in std_logic
  );

end encoders;

architecture arch of encoders is
  signal endat_slave_inst_BITS : std_logic_vector(5 downto 0);
  signal qdec_inst_LINKUP_INCR : std_logic_vector(31 downto 0);
  signal ssi_err_det_inst_ssi_frame_i : std_logic;
  signal endat_master_inst_BITS : std_logic_vector(5 downto 0);
  signal endat_sniffer_inst_BITS : std_logic_vector(5 downto 0);
  signal IOBUF_Am0_T : std_logic;
  signal IOBUF_Bm0_T : std_logic;
  signal IOBUF_Zm0_I : std_logic;
  signal IOBUF_Zm0_T : std_logic;
  signal IOBUF_As0_I : std_logic;
  signal IOBUF_As0_T : std_logic;
  signal IOBUF_Bs0_T : std_logic;
  signal IOBUF_Zs0_I : std_logic;
  signal IOBUF_Zs0_T : std_logic;
  signal qenc_inst_QSTATE : std_logic_vector(31 downto 0);
  signal qenc_inst_a_o : std_logic;
  signal qenc_inst_b_o : std_logic;
  signal qenc_inst_step_o : std_logic;
  signal qenc_inst_dir_o : std_logic;
  signal ssi_slave_inst_ssi_dat_o : std_logic;
  signal biss_slave_inst_health_o : std_logic_vector(31 downto 0);
  signal biss_slave_inst_biss_dat_o : std_logic;
  signal endat_slave_inst_health_o : std_logic_vector(31 downto 0);
  signal endat_slave_inst_endat_dat_o : std_logic;
  signal endat_slave_inst_endat_dat_oe_o : std_logic;
  signal qdec_inst_HOMED : std_logic_vector(31 downto 0);
  signal qdec_inst_out_o : std_logic_vector(31 downto 0);
  signal ssi_master_inst_ssi_sck_o : std_logic;
  signal ssi_master_inst_posn_o : std_logic_vector(31 downto 0);
  signal ssi_master_inst_posn_valid_o : std_logic;
  signal ssi_master_inst_ssi_frame_o : std_logic;
  signal ssi_sniffer_inst_error_o : std_logic;
  signal ssi_sniffer_inst_posn_o : std_logic_vector(31 downto 0);
  signal ssi_sniffer_inst_ssi_frame_o : std_logic;
  signal ssi_err_det_inst_link_up_o : std_logic;
  signal biss_master_inst_link_up_o : std_logic;
  signal biss_master_inst_health_o : std_logic_vector(31 downto 0);
  signal biss_master_inst_biss_sck_o : std_logic;
  signal biss_master_inst_posn_o : std_logic_vector(31 downto 0);
  signal biss_master_inst_posn_valid_o : std_logic;
  signal biss_sniffer_inst_link_up_o : std_logic;
  signal biss_sniffer_inst_health_o : std_logic_vector(31 downto 0);
  signal biss_sniffer_inst_error_o : std_logic;
  signal biss_sniffer_inst_posn_o : std_logic_vector(31 downto 0);
  signal endat_master_inst_link_up_o : std_logic;
  signal endat_master_inst_health_o : std_logic_vector(31 downto 0);
  signal endat_master_inst_endat_sck_o : std_logic;
  signal endat_master_inst_endat_dat_o : std_logic;
  signal endat_master_inst_endat_dat_oe_o : std_logic;
  signal endat_master_inst_posn_o : std_logic_vector(31 downto 0);
  signal endat_master_inst_posn_valid_o : std_logic;
  signal endat_sniffer_inst_link_up_o : std_logic;
  signal endat_sniffer_inst_health_o : std_logic_vector(31 downto 0);
  signal endat_sniffer_inst_posn_o : std_logic_vector(31 downto 0);
  signal endat_sniffer_inst_posn_valid_o : std_logic;
  signal IOBUF_Am0_O : std_logic;
  signal IOBUF_Bm0_O : std_logic;
  signal IOBUF_Zm0_O : std_logic;
  signal a_filt_filt_o : std_logic;
  signal b_filt_filt_o : std_logic;
  signal z_filt_filt_o : std_logic;
  signal datain_filt_filt_o : std_logic;
  signal IOBUF_As0_O : std_logic;
  signal IOBUF_Bs0_O : std_logic;
  signal IOBUF_Zs0_O : std_logic;
  signal clkin_filt_filt_o : std_logic;
  signal sdatin_filt_filt_o : std_logic;

  signal c_ABZ_PASSTHROUGH : std_logic_vector(2 downto 0);
  signal c_DATA_PASSTHROUGH : std_logic_vector(2 downto 0);
  signal c_BISS : std_logic_vector(2 downto 0);
  signal c_enDat : std_logic_vector(2 downto 0);
  signal A_IN : std_logic;
  signal B_IN : std_logic;
  signal Z_IN : std_logic;
  signal DATA_IN : std_logic;
  signal SDAT_IN : std_logic;
  signal CLK_IN : std_logic;
  signal posn : std_logic_vector(31 downto 0) := pkg_stdLogicVector("00000000000000000000000000000000");
  signal bits_not_used : unsigned(4 downto 0) := pkg_unsigned("00000");
  signal inenc_ctrl_4 : std_logic_vector(2 downto 0) := pkg_stdLogicVector("111");
  signal outenc_ctrl_4 : std_logic_vector(2 downto 0) := pkg_stdLogicVector("000");
  signal inenc_dir : std_logic;
  signal outenc_dir : std_logic;
  signal monitor_card : std_logic;
  signal OUTENC_PROTOCOL : std_logic_vector(2 downto 0);
  signal endat_slave_oe : std_logic;
  signal A_OUT : std_logic;
  signal B_OUT : std_logic;
  signal Z_OUT : std_logic;
  signal DATA_OUT : std_logic;
  signal when_encoders_l161 : std_logic;
  signal topIdx : unsigned(4 downto 0);
  signal signIdx : unsigned(4 downto 0);
  signal isUnsigned : std_logic;
  signal when_encoders_l182 : std_logic;
  signal when_encoders_l182_1 : std_logic;
  signal when_encoders_l182_2 : std_logic;
  signal when_encoders_l182_3 : std_logic;
  signal when_encoders_l182_4 : std_logic;
  signal when_encoders_l182_5 : std_logic;
  signal when_encoders_l182_6 : std_logic;
  signal when_encoders_l182_7 : std_logic;
  signal when_encoders_l182_8 : std_logic;
  signal when_encoders_l182_9 : std_logic;
  signal when_encoders_l182_10 : std_logic;
  signal when_encoders_l182_11 : std_logic;
  signal when_encoders_l182_12 : std_logic;
  signal when_encoders_l182_13 : std_logic;
  signal when_encoders_l182_14 : std_logic;
  signal when_encoders_l182_15 : std_logic;
  signal when_encoders_l182_16 : std_logic;
  signal when_encoders_l182_17 : std_logic;
  signal when_encoders_l182_18 : std_logic;
  signal when_encoders_l182_19 : std_logic;
  signal when_encoders_l182_20 : std_logic;
  signal when_encoders_l182_21 : std_logic;
  signal when_encoders_l182_22 : std_logic;
  signal when_encoders_l182_23 : std_logic;
  signal when_encoders_l182_24 : std_logic;
  signal when_encoders_l182_25 : std_logic;
  signal when_encoders_l182_26 : std_logic;
  signal when_encoders_l182_27 : std_logic;
  signal when_encoders_l182_28 : std_logic;
  signal when_encoders_l182_29 : std_logic;
  signal when_encoders_l182_30 : std_logic;
  signal when_encoders_l182_31 : std_logic;
  signal linkup_incr : std_logic;
  signal endat_master_oe : std_logic;
  signal CLK_OUT : std_logic;
  signal when_encoders_l271 : std_logic;
  signal outenc_abz : std_logic;
begin
  qenc_inst : entity work.qenc
    port map ( 
      reset_i => reset_i,
      enable_i => enable_i,
      posn_i => posn_i,
      QPERIOD => QPERIOD_i,
      QPERIOD_WSTB => QPERIOD_WSTB_i,
      QSTATE => qenc_inst_QSTATE,
      a_o => qenc_inst_a_o,
      b_o => qenc_inst_b_o,
      step_o => qenc_inst_step_o,
      dir_o => qenc_inst_dir_o,
      clk_i => clk_i 
    );
  ssi_slave_inst : entity work.ssi_slave
    port map ( 
      reset_i => reset_i,
      ENCODING => OUTENC_ENCODING_i,
      BITS => OUTENC_BITS_i,
      posn_i => posn_i,
      ssi_sck_i => CLK_IN,
      ssi_dat_o => ssi_slave_inst_ssi_dat_o,
      clk_i => clk_i 
    );
  biss_slave_inst : entity work.biss_slave
    port map ( 
      reset_i => reset_i,
      ENCODING => OUTENC_ENCODING_i,
      BITS => OUTENC_BITS_i,
      enable_i => enable_i,
      GENERATOR_ERROR => GENERATOR_ERROR_i,
      health_o => biss_slave_inst_health_o,
      posn_i => posn_i,
      biss_sck_i => CLK_IN,
      biss_dat_o => biss_slave_inst_biss_dat_o,
      clk_i => clk_i 
    );
  endat_slave_inst : entity work.endat_slave
    port map ( 
      reset_i => reset_i,
      BITS => endat_slave_inst_BITS,
      GENERATOR_ERROR => GENERATOR_ERROR_i,
      health_o => endat_slave_inst_health_o,
      posn_i => posn_i,
      endat_sck_i => CLK_IN,
      endat_dat_i => SDAT_IN,
      endat_dat_o => endat_slave_inst_endat_dat_o,
      endat_dat_oe_o => endat_slave_inst_endat_dat_oe_o,
      clk_i => clk_i 
    );
  qdec_inst : entity work.qdec
    port map ( 
      LINKUP_INCR => qdec_inst_LINKUP_INCR,
      a_i => A_IN,
      b_i => B_IN,
      z_i => Z_IN,
      RST_ON_Z => RST_ON_Z_i,
      SETP => SETP_i,
      SETP_WSTB => SETP_WSTB_i,
      HOMED => qdec_inst_HOMED,
      out_o => qdec_inst_out_o,
      clk_i => clk_i 
    );
  ssi_master_inst : entity work.ssi_master
    port map ( 
      reset_i => reset_i,
      ENCODING => INENC_ENCODING_i,
      BITS => INENC_BITS_i,
      CLK_PERIOD => CLK_PERIOD_i,
      FRAME_PERIOD => FRAME_PERIOD_i,
      ssi_sck_o => ssi_master_inst_ssi_sck_o,
      ssi_dat_i => DATA_IN,
      posn_o => ssi_master_inst_posn_o,
      posn_valid_o => ssi_master_inst_posn_valid_o,
      ssi_frame_o => ssi_master_inst_ssi_frame_o,
      clk_i => clk_i 
    );
  ssi_sniffer_inst : entity work.ssi_sniffer
    port map ( 
      reset_i => reset_i,
      ENCODING => INENC_ENCODING_i,
      BITS => INENC_BITS_i,
      error_o => ssi_sniffer_inst_error_o,
      ssi_sck_i => CLK_IN,
      ssi_dat_i => DATA_IN,
      posn_o => ssi_sniffer_inst_posn_o,
      ssi_frame_o => ssi_sniffer_inst_ssi_frame_o,
      clk_i => clk_i 
    );
  ssi_err_det_inst : entity work.ssi_error_detect
    port map ( 
      serial_dat_i => DATA_IN,
      ssi_frame_i => ssi_err_det_inst_ssi_frame_i,
      link_up_o => ssi_err_det_inst_link_up_o,
      clk_i => clk_i 
    );
  biss_master_inst : entity work.biss_master
    port map ( 
      reset_i => reset_i,
      ENCODING => INENC_ENCODING_i,
      BITS => INENC_BITS_i,
      link_up_o => biss_master_inst_link_up_o,
      health_o => biss_master_inst_health_o,
      CLK_PERIOD => CLK_PERIOD_i,
      FRAME_PERIOD => FRAME_PERIOD_i,
      biss_sck_o => biss_master_inst_biss_sck_o,
      biss_dat_i => DATA_IN,
      posn_o => biss_master_inst_posn_o,
      posn_valid_o => biss_master_inst_posn_valid_o,
      clk_i => clk_i 
    );
  biss_sniffer_inst : entity work.biss_sniffer
    port map ( 
      reset_i => reset_i,
      ENCODING => INENC_ENCODING_i,
      BITS => INENC_BITS_i,
      link_up_o => biss_sniffer_inst_link_up_o,
      health_o => biss_sniffer_inst_health_o,
      error_o => biss_sniffer_inst_error_o,
      ssi_sck_i => CLK_IN,
      ssi_dat_i => DATA_IN,
      posn_o => biss_sniffer_inst_posn_o,
      clk_i => clk_i 
    );
  endat_master_inst : entity work.endat_master
    port map ( 
      reset_i => reset_i,
      BITS => endat_master_inst_BITS,
      CLK_PERIOD => CLK_PERIOD_i,
      FRAME_PERIOD => FRAME_PERIOD_i,
      DELAY_COMP => DELAY_COMP_i,
      link_up_o => endat_master_inst_link_up_o,
      health_o => endat_master_inst_health_o,
      endat_sck_o => endat_master_inst_endat_sck_o,
      endat_dat_i => DATA_IN,
      endat_dat_o => endat_master_inst_endat_dat_o,
      endat_dat_oe_o => endat_master_inst_endat_dat_oe_o,
      posn_o => endat_master_inst_posn_o,
      posn_valid_o => endat_master_inst_posn_valid_o,
      clk_i => clk_i 
    );
  endat_sniffer_inst : entity work.endat_sniffer
    port map ( 
      reset_i => reset_i,
      BITS => endat_sniffer_inst_BITS,
      link_up_o => endat_sniffer_inst_link_up_o,
      health_o => endat_sniffer_inst_health_o,
      endat_sck_i => CLK_IN,
      endat_dat_i => DATA_IN,
      posn_o => endat_sniffer_inst_posn_o,
      posn_valid_o => endat_sniffer_inst_posn_valid_o,
      clk_i => clk_i 
    );
  IOBUF_Am0 : entity work.iobuf_registered
    port map ( 
      I => endat_master_inst_endat_dat_o,
      O => IOBUF_Am0_O,
      T => IOBUF_Am0_T,
      IO => Am0_pad_io,
      clk_i => clk_i 
    );
  IOBUF_Bm0 : entity work.iobuf_registered
    port map ( 
      I => CLK_OUT,
      O => IOBUF_Bm0_O,
      T => IOBUF_Bm0_T,
      IO => Bm0_pad_io,
      clk_i => clk_i 
    );
  IOBUF_Zm0 : entity work.iobuf_registered
    port map ( 
      I => IOBUF_Zm0_I,
      O => IOBUF_Zm0_O,
      T => IOBUF_Zm0_T,
      IO => Zm0_pad_io,
      clk_i => clk_i 
    );
  a_filt : entity work.delay_filter
    port map ( 
      reset_i => reset_i,
      pulse_i => IOBUF_Am0_O,
      filt_o => a_filt_filt_o,
      clk_i => clk_i 
    );
  b_filt : entity work.delay_filter
    port map ( 
      reset_i => reset_i,
      pulse_i => IOBUF_Bm0_O,
      filt_o => b_filt_filt_o,
      clk_i => clk_i 
    );
  z_filt : entity work.delay_filter
    port map ( 
      reset_i => reset_i,
      pulse_i => IOBUF_Zm0_O,
      filt_o => z_filt_filt_o,
      clk_i => clk_i 
    );
  datain_filt : entity work.delay_filter
    port map ( 
      reset_i => reset_i,
      pulse_i => IOBUF_Am0_O,
      filt_o => datain_filt_filt_o,
      clk_i => clk_i 
    );
  IOBUF_As0 : entity work.iobuf_registered
    port map ( 
      I => IOBUF_As0_I,
      O => IOBUF_As0_O,
      T => IOBUF_As0_T,
      IO => As0_pad_io,
      clk_i => clk_i 
    );
  IOBUF_Bs0 : entity work.iobuf_registered
    port map ( 
      I => B_OUT,
      O => IOBUF_Bs0_O,
      T => IOBUF_Bs0_T,
      IO => Bs0_pad_io,
      clk_i => clk_i 
    );
  IOBUF_Zs0 : entity work.iobuf_registered
    port map ( 
      I => IOBUF_Zs0_I,
      O => IOBUF_Zs0_O,
      T => IOBUF_Zs0_T,
      IO => Zs0_pad_io,
      clk_i => clk_i 
    );
  clkin_filt : entity work.delay_filter
    port map ( 
      reset_i => reset_i,
      pulse_i => IOBUF_Bs0_O,
      filt_o => clkin_filt_filt_o,
      clk_i => clk_i 
    );
  sdatin_filt : entity work.delay_filter
    port map ( 
      reset_i => reset_i,
      pulse_i => IOBUF_As0_O,
      filt_o => sdatin_filt_filt_o,
      clk_i => clk_i 
    );
  c_ABZ_PASSTHROUGH <= pkg_stdLogicVector("100");
  c_DATA_PASSTHROUGH <= pkg_stdLogicVector("101");
  c_BISS <= pkg_stdLogicVector("010");
  c_enDat <= pkg_stdLogicVector("011");
  inenc_dir <= pkg_toStdLogic(true);
  outenc_dir <= pkg_toStdLogic(false);
  monitor_card <= pkg_toStdLogic(pkg_extract(DCARD_MODE_i,3,1) = pkg_stdLogicVector("011"));
  OUTENC_PROTOCOL <= pkg_mux(monitor_card,INENC_PROTOCOL_i,OUTENC_PROTOCOL_i);
  QSTATE_o <= qenc_inst_QSTATE;
  endat_slave_inst_BITS <= pkg_extract(OUTENC_BITS_i,5,0);
  endat_slave_oe <= pkg_mux((pkg_toStdLogic(OUTENC_PROTOCOL = c_enDat) and (not monitor_card)),endat_slave_inst_endat_dat_oe_o,pkg_toStdLogic(false));
  A_OUT <= pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_ABZ_PASSTHROUGH),a_ext_i,qenc_inst_a_o);
  B_OUT <= pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_ABZ_PASSTHROUGH),b_ext_i,qenc_inst_b_o);
  Z_OUT <= pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_ABZ_PASSTHROUGH),z_ext_i,pkg_toStdLogic(false));
  DATA_OUT <= pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_DATA_PASSTHROUGH),data_ext_i,pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_BISS),biss_slave_inst_biss_dat_o,pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_enDat),endat_slave_inst_endat_dat_o,ssi_slave_inst_ssi_dat_o)));
  when_encoders_l161 <= pkg_toStdLogic(pkg_extract(DCARD_MODE_i,18,16) /= OUTENC_PROTOCOL);
  topIdx <= (((pkg_unsigned("11111") - bits_not_used) - unsigned(MSB_DISCARD_i)) - unsigned(LSB_DISCARD_i));
  signIdx <= (pkg_unsigned("11111") - (bits_not_used + unsigned(MSB_DISCARD_i)));
  isUnsigned <= (pkg_toStdLogic(INENC_ENCODING_i = pkg_stdLogicVector("00")) or pkg_toStdLogic(INENC_ENCODING_i = pkg_stdLogicVector("01")));
  when_encoders_l182 <= pkg_toStdLogic(topIdx < pkg_unsigned("11111"));
  when_encoders_l182_1 <= pkg_toStdLogic(topIdx < pkg_unsigned("11110"));
  when_encoders_l182_2 <= pkg_toStdLogic(topIdx < pkg_unsigned("11101"));
  when_encoders_l182_3 <= pkg_toStdLogic(topIdx < pkg_unsigned("11100"));
  when_encoders_l182_4 <= pkg_toStdLogic(topIdx < pkg_unsigned("11011"));
  when_encoders_l182_5 <= pkg_toStdLogic(topIdx < pkg_unsigned("11010"));
  when_encoders_l182_6 <= pkg_toStdLogic(topIdx < pkg_unsigned("11001"));
  when_encoders_l182_7 <= pkg_toStdLogic(topIdx < pkg_unsigned("11000"));
  when_encoders_l182_8 <= pkg_toStdLogic(topIdx < pkg_unsigned("10111"));
  when_encoders_l182_9 <= pkg_toStdLogic(topIdx < pkg_unsigned("10110"));
  when_encoders_l182_10 <= pkg_toStdLogic(topIdx < pkg_unsigned("10101"));
  when_encoders_l182_11 <= pkg_toStdLogic(topIdx < pkg_unsigned("10100"));
  when_encoders_l182_12 <= pkg_toStdLogic(topIdx < pkg_unsigned("10011"));
  when_encoders_l182_13 <= pkg_toStdLogic(topIdx < pkg_unsigned("10010"));
  when_encoders_l182_14 <= pkg_toStdLogic(topIdx < pkg_unsigned("10001"));
  when_encoders_l182_15 <= pkg_toStdLogic(topIdx < pkg_unsigned("10000"));
  when_encoders_l182_16 <= pkg_toStdLogic(topIdx < pkg_unsigned("01111"));
  when_encoders_l182_17 <= pkg_toStdLogic(topIdx < pkg_unsigned("01110"));
  when_encoders_l182_18 <= pkg_toStdLogic(topIdx < pkg_unsigned("01101"));
  when_encoders_l182_19 <= pkg_toStdLogic(topIdx < pkg_unsigned("01100"));
  when_encoders_l182_20 <= pkg_toStdLogic(topIdx < pkg_unsigned("01011"));
  when_encoders_l182_21 <= pkg_toStdLogic(topIdx < pkg_unsigned("01010"));
  when_encoders_l182_22 <= pkg_toStdLogic(topIdx < pkg_unsigned("01001"));
  when_encoders_l182_23 <= pkg_toStdLogic(topIdx < pkg_unsigned("01000"));
  when_encoders_l182_24 <= pkg_toStdLogic(topIdx < pkg_unsigned("00111"));
  when_encoders_l182_25 <= pkg_toStdLogic(topIdx < pkg_unsigned("00110"));
  when_encoders_l182_26 <= pkg_toStdLogic(topIdx < pkg_unsigned("00101"));
  when_encoders_l182_27 <= pkg_toStdLogic(topIdx < pkg_unsigned("00100"));
  when_encoders_l182_28 <= pkg_toStdLogic(topIdx < pkg_unsigned("00011"));
  when_encoders_l182_29 <= pkg_toStdLogic(topIdx < pkg_unsigned("00010"));
  when_encoders_l182_30 <= pkg_toStdLogic(topIdx < pkg_unsigned("00001"));
  when_encoders_l182_31 <= pkg_toStdLogic(topIdx < pkg_unsigned("00000"));
  linkup_incr <= (not pkg_extract(DCARD_MODE_i,0));
  qdec_inst_LINKUP_INCR <= pkg_cat(pkg_stdLogicVector("0000000000000000000000000000000"),pkg_toStdLogicVector(linkup_incr));
  ssi_err_det_inst_ssi_frame_i <= pkg_mux(monitor_card,ssi_sniffer_inst_ssi_frame_o,ssi_master_inst_ssi_frame_o);
  endat_master_inst_BITS <= pkg_extract(INENC_BITS_i,5,0);
  endat_sniffer_inst_BITS <= pkg_extract(INENC_BITS_i,5,0);
  endat_master_oe <= pkg_mux((pkg_toStdLogic(INENC_PROTOCOL_i = c_enDat) and (not monitor_card)),endat_master_inst_endat_dat_oe_o,pkg_toStdLogic(false));
  CLK_OUT <= pkg_mux(CLK_SRC_i,clk_out_ext_i,pkg_mux(pkg_toStdLogic(INENC_PROTOCOL_i = c_BISS),biss_master_inst_biss_sck_o,pkg_mux(pkg_toStdLogic(INENC_PROTOCOL_i = c_enDat),endat_master_inst_endat_sck_o,ssi_master_inst_ssi_sck_o)));
  when_encoders_l271 <= pkg_toStdLogic(pkg_extract(DCARD_MODE_i,10,8) /= INENC_PROTOCOL_i);
  IOBUF_Am0_T <= pkg_extract(inenc_ctrl_4,2);
  IOBUF_Bm0_T <= pkg_extract(inenc_ctrl_4,1);
  IOBUF_Zm0_I <= pkg_mux(pkg_toStdLogic(INENC_PROTOCOL_i = c_enDat),endat_master_oe,(not inenc_dir));
  IOBUF_Zm0_T <= pkg_extract(inenc_ctrl_4,0);
  A_IN <= a_filt_filt_o;
  B_IN <= b_filt_filt_o;
  Z_IN <= z_filt_filt_o;
  DATA_IN <= datain_filt_filt_o;
  outenc_abz <= pkg_toStdLogic(pkg_extract(OUTENC_PROTOCOL,1,0) = pkg_stdLogicVector("00"));
  IOBUF_As0_I <= pkg_mux(outenc_abz,A_OUT,DATA_OUT);
  IOBUF_As0_T <= pkg_extract(outenc_ctrl_4,2);
  IOBUF_Bs0_T <= pkg_extract(outenc_ctrl_4,1);
  IOBUF_Zs0_I <= pkg_mux(outenc_abz,Z_OUT,pkg_mux(pkg_toStdLogic(OUTENC_PROTOCOL = c_enDat),endat_slave_oe,(not outenc_dir)));
  IOBUF_Zs0_T <= pkg_extract(outenc_ctrl_4,0);
  INENC_A_o <= A_IN;
  INENC_B_o <= B_IN;
  INENC_Z_o <= Z_IN;
  INENC_DATA_o <= DATA_IN;
  clk_int_o <= CLK_IN;
  CLK_IN <= clkin_filt_filt_o;
  SDAT_IN <= sdatin_filt_filt_o;
  process(clk_i)
  begin
    if rising_edge(clk_i) then
      if monitor_card = '1' then
        OUTENC_HEALTH_o <= pkg_stdLogicVector("00000000000000000000000000000011");
      else
        if when_encoders_l161 = '1' then
          OUTENC_HEALTH_o <= pkg_stdLogicVector("00000000000000000000000000000100");
        else
          if (OUTENC_PROTOCOL = c_BISS) then
              OUTENC_HEALTH_o <= biss_slave_inst_health_o;
          elsif (OUTENC_PROTOCOL = c_enDat) then
              OUTENC_HEALTH_o <= endat_slave_inst_health_o;
          else
              OUTENC_HEALTH_o <= pkg_stdLogicVector("00000000000000000000000000000000");
          end if;
        end if;
      end if;
      bits_not_used <= (pkg_unsigned("11111") - (unsigned(pkg_extract(INENC_BITS_i,4,0)) - pkg_unsigned("00001")));
      if when_encoders_l182 = '1' then
        posn_o(31) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(31) <= pkg_extract(posn,to_integer((pkg_unsigned("11111") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_1 = '1' then
        posn_o(30) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(30) <= pkg_extract(posn,to_integer((pkg_unsigned("11110") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_2 = '1' then
        posn_o(29) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(29) <= pkg_extract(posn,to_integer((pkg_unsigned("11101") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_3 = '1' then
        posn_o(28) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(28) <= pkg_extract(posn,to_integer((pkg_unsigned("11100") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_4 = '1' then
        posn_o(27) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(27) <= pkg_extract(posn,to_integer((pkg_unsigned("11011") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_5 = '1' then
        posn_o(26) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(26) <= pkg_extract(posn,to_integer((pkg_unsigned("11010") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_6 = '1' then
        posn_o(25) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(25) <= pkg_extract(posn,to_integer((pkg_unsigned("11001") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_7 = '1' then
        posn_o(24) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(24) <= pkg_extract(posn,to_integer((pkg_unsigned("11000") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_8 = '1' then
        posn_o(23) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(23) <= pkg_extract(posn,to_integer((pkg_unsigned("10111") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_9 = '1' then
        posn_o(22) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(22) <= pkg_extract(posn,to_integer((pkg_unsigned("10110") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_10 = '1' then
        posn_o(21) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(21) <= pkg_extract(posn,to_integer((pkg_unsigned("10101") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_11 = '1' then
        posn_o(20) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(20) <= pkg_extract(posn,to_integer((pkg_unsigned("10100") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_12 = '1' then
        posn_o(19) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(19) <= pkg_extract(posn,to_integer((pkg_unsigned("10011") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_13 = '1' then
        posn_o(18) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(18) <= pkg_extract(posn,to_integer((pkg_unsigned("10010") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_14 = '1' then
        posn_o(17) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(17) <= pkg_extract(posn,to_integer((pkg_unsigned("10001") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_15 = '1' then
        posn_o(16) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(16) <= pkg_extract(posn,to_integer((pkg_unsigned("10000") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_16 = '1' then
        posn_o(15) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(15) <= pkg_extract(posn,to_integer((pkg_unsigned("01111") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_17 = '1' then
        posn_o(14) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(14) <= pkg_extract(posn,to_integer((pkg_unsigned("01110") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_18 = '1' then
        posn_o(13) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(13) <= pkg_extract(posn,to_integer((pkg_unsigned("01101") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_19 = '1' then
        posn_o(12) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(12) <= pkg_extract(posn,to_integer((pkg_unsigned("01100") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_20 = '1' then
        posn_o(11) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(11) <= pkg_extract(posn,to_integer((pkg_unsigned("01011") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_21 = '1' then
        posn_o(10) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(10) <= pkg_extract(posn,to_integer((pkg_unsigned("01010") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_22 = '1' then
        posn_o(9) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(9) <= pkg_extract(posn,to_integer((pkg_unsigned("01001") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_23 = '1' then
        posn_o(8) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(8) <= pkg_extract(posn,to_integer((pkg_unsigned("01000") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_24 = '1' then
        posn_o(7) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(7) <= pkg_extract(posn,to_integer((pkg_unsigned("00111") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_25 = '1' then
        posn_o(6) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(6) <= pkg_extract(posn,to_integer((pkg_unsigned("00110") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_26 = '1' then
        posn_o(5) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(5) <= pkg_extract(posn,to_integer((pkg_unsigned("00101") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_27 = '1' then
        posn_o(4) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(4) <= pkg_extract(posn,to_integer((pkg_unsigned("00100") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_28 = '1' then
        posn_o(3) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(3) <= pkg_extract(posn,to_integer((pkg_unsigned("00011") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_29 = '1' then
        posn_o(2) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(2) <= pkg_extract(posn,to_integer((pkg_unsigned("00010") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_30 = '1' then
        posn_o(1) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(1) <= pkg_extract(posn,to_integer((pkg_unsigned("00001") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l182_31 = '1' then
        posn_o(0) <= pkg_mux(isUnsigned,pkg_toStdLogic(false),pkg_extract(posn,to_integer(signIdx)));
      else
        posn_o(0) <= pkg_extract(posn,to_integer((pkg_unsigned("00000") + unsigned(LSB_DISCARD_i))));
      end if;
      if when_encoders_l271 = '1' then
        INENC_HEALTH_o <= pkg_stdLogicVector("00000000000000000000000000000110");
      else
        if (INENC_PROTOCOL_i = pkg_stdLogicVector("000")) then
            posn <= qdec_inst_out_o;
            STATUS_o(0) <= linkup_incr;
            INENC_HEALTH_o(0) <= (not linkup_incr);
            INENC_HEALTH_o(31 downto 1) <= pkg_stdLogicVector("0000000000000000000000000000000");
            HOMED_o <= qdec_inst_HOMED;
        elsif (INENC_PROTOCOL_i = pkg_stdLogicVector("001")) then
            posn <= pkg_mux(monitor_card,ssi_sniffer_inst_posn_o,ssi_master_inst_posn_o);
            HOMED_o <= pkg_stdLogicVector("00000000000000000000000000000001");
            STATUS_o(0) <= ssi_err_det_inst_link_up_o;
            INENC_HEALTH_o <= pkg_mux(ssi_err_det_inst_link_up_o,pkg_stdLogicVector("00000000000000000000000000000000"),pkg_stdLogicVector("00000000000000000000000000000010"));
        elsif (INENC_PROTOCOL_i = pkg_stdLogicVector("010")) then
            if monitor_card = '1' then
              posn <= biss_sniffer_inst_posn_o;
              STATUS_o(0) <= biss_sniffer_inst_link_up_o;
              INENC_HEALTH_o <= biss_sniffer_inst_health_o;
            else
              posn <= biss_master_inst_posn_o;
              STATUS_o(0) <= biss_master_inst_link_up_o;
              INENC_HEALTH_o <= biss_master_inst_health_o;
            end if;
            HOMED_o <= pkg_stdLogicVector("00000000000000000000000000000001");
        elsif (INENC_PROTOCOL_i = c_enDat) then
            if monitor_card = '1' then
              posn <= endat_sniffer_inst_posn_o;
              STATUS_o(0) <= endat_sniffer_inst_link_up_o;
              INENC_HEALTH_o <= endat_sniffer_inst_health_o;
            else
              posn <= endat_master_inst_posn_o;
              STATUS_o(0) <= endat_master_inst_link_up_o;
              INENC_HEALTH_o <= endat_master_inst_health_o;
            end if;
            HOMED_o <= pkg_stdLogicVector("00000000000000000000000000000001");
        else
            INENC_HEALTH_o <= pkg_stdLogicVector("00000000000000000000000000000101");
            posn <= pkg_stdLogicVector("00000000000000000000000000000000");
            STATUS_o <= pkg_stdLogicVector("00000000000000000000000000000000");
            HOMED_o <= pkg_stdLogicVector("00000000000000000000000000000001");
        end if;
      end if;
      if reset_i = '1' then
        inenc_ctrl_4 <= pkg_stdLogicVector("111");
      else
        case INENC_PROTOCOL_i is
          when "001" =>
            inenc_ctrl_4 <= pkg_stdLogicVector("100");
          when "010" =>
            inenc_ctrl_4 <= pkg_cat(pkg_toStdLogicVector(inenc_dir),pkg_stdLogicVector("00"));
          when "011" =>
            inenc_ctrl_4 <= pkg_cat(pkg_toStdLogicVector((not endat_master_oe)),pkg_stdLogicVector("00"));
          when others =>
            inenc_ctrl_4 <= pkg_stdLogicVector("111");
        end case;
      end if;
      if reset_i = '1' then
        outenc_ctrl_4 <= pkg_stdLogicVector("000");
      else
        case OUTENC_PROTOCOL is
          when "001" | "101" =>
            outenc_ctrl_4 <= pkg_stdLogicVector("010");
          when "010" =>
            outenc_ctrl_4 <= pkg_cat(pkg_toStdLogicVector(outenc_dir),pkg_stdLogicVector("10"));
          when "011" =>
            outenc_ctrl_4 <= pkg_cat(pkg_toStdLogicVector((not endat_slave_oe)),pkg_stdLogicVector("10"));
          when others =>
            outenc_ctrl_4 <= pkg_stdLogicVector("000");
        end case;
      end if;
    end if;
  end process;

end arch;


--outenc_ctrl_1 replaced by outenc_ctrl


--inenc_ctrl_1 replaced by inenc_ctrl


--encoders_1 replaced by encoders


--outenc_ctrl_2 replaced by outenc_ctrl


--inenc_ctrl_2 replaced by inenc_ctrl


--encoders_2 replaced by encoders


--outenc_ctrl_3 replaced by outenc_ctrl


--inenc_ctrl_3 replaced by inenc_ctrl


--encoders_3 replaced by encoders

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity encoders_block is
  port(
    reset_i : in std_logic;
    OUTENC_read_strobe_i : in std_logic;
    OUTENC_read_data_o : out std_logic_vector(31 downto 0);
    OUTENC_read_ack_o : out std_logic;
    OUTENC_write_strobe_i : in std_logic;
    OUTENC_write_ack_o : out std_logic;
    INENC_read_strobe_i : in std_logic;
    INENC_read_data_o : out std_logic_vector(31 downto 0);
    INENC_read_ack_o : out std_logic;
    INENC_write_strobe_i : in std_logic;
    INENC_write_ack_o : out std_logic;
    read_address_i : in std_logic_vector(5 downto 0);
    write_address_i : in std_logic_vector(5 downto 0);
    write_data_i : in std_logic_vector(31 downto 0);
    INENC_A_o : out std_logic;
    INENC_B_o : out std_logic;
    INENC_Z_o : out std_logic;
    INENC_DATA_o : out std_logic;
    OUTENC_PROTOCOL_o : out std_logic_vector(31 downto 0);
    OUTENC_PROTOCOL_WSTB_o : out std_logic;
    INENC_PROTOCOL_o : out std_logic_vector(31 downto 0);
    INENC_PROTOCOL_WSTB_o : out std_logic;
    OUTENC_CONN_OUT_o : out std_logic;
    INENC_CONN_OUT_o : out std_logic;
    clk_int_o : out std_logic;
    Am0_pad_io : inout std_logic;
    Bm0_pad_io : inout std_logic;
    Zm0_pad_io : inout std_logic;
    As0_pad_io : inout std_logic;
    Bs0_pad_io : inout std_logic;
    Zs0_pad_io : inout std_logic;
    DCARD_MODE_i : in std_logic_vector(31 downto 0);
    bit_bus_i : in std_logic_vector(127 downto 0);
    pos_bus_i_0 : in std_logic_vector(31 downto 0);
    pos_bus_i_1 : in std_logic_vector(31 downto 0);
    pos_bus_i_2 : in std_logic_vector(31 downto 0);
    pos_bus_i_3 : in std_logic_vector(31 downto 0);
    pos_bus_i_4 : in std_logic_vector(31 downto 0);
    pos_bus_i_5 : in std_logic_vector(31 downto 0);
    pos_bus_i_6 : in std_logic_vector(31 downto 0);
    pos_bus_i_7 : in std_logic_vector(31 downto 0);
    pos_bus_i_8 : in std_logic_vector(31 downto 0);
    pos_bus_i_9 : in std_logic_vector(31 downto 0);
    pos_bus_i_10 : in std_logic_vector(31 downto 0);
    pos_bus_i_11 : in std_logic_vector(31 downto 0);
    pos_bus_i_12 : in std_logic_vector(31 downto 0);
    pos_bus_i_13 : in std_logic_vector(31 downto 0);
    pos_bus_i_14 : in std_logic_vector(31 downto 0);
    pos_bus_i_15 : in std_logic_vector(31 downto 0);
    pos_bus_i_16 : in std_logic_vector(31 downto 0);
    pos_bus_i_17 : in std_logic_vector(31 downto 0);
    pos_bus_i_18 : in std_logic_vector(31 downto 0);
    pos_bus_i_19 : in std_logic_vector(31 downto 0);
    pos_bus_i_20 : in std_logic_vector(31 downto 0);
    pos_bus_i_21 : in std_logic_vector(31 downto 0);
    pos_bus_i_22 : in std_logic_vector(31 downto 0);
    pos_bus_i_23 : in std_logic_vector(31 downto 0);
    pos_bus_i_24 : in std_logic_vector(31 downto 0);
    pos_bus_i_25 : in std_logic_vector(31 downto 0);
    pos_bus_i_26 : in std_logic_vector(31 downto 0);
    pos_bus_i_27 : in std_logic_vector(31 downto 0);
    pos_bus_i_28 : in std_logic_vector(31 downto 0);
    pos_bus_i_29 : in std_logic_vector(31 downto 0);
    pos_bus_i_30 : in std_logic_vector(31 downto 0);
    pos_bus_i_31 : in std_logic_vector(31 downto 0);
    posn_o : out std_logic_vector(31 downto 0);
    clk_i : in std_logic
  );

end encoders_block;

architecture arch of encoders_block is
  signal encoders_inst_GENERATOR_ERROR_i : std_logic;
  signal encoders_inst_OUTENC_PROTOCOL_i : std_logic_vector(2 downto 0);
  signal encoders_inst_OUTENC_ENCODING_i : std_logic_vector(1 downto 0);
  signal encoders_inst_OUTENC_BITS_i : std_logic_vector(7 downto 0);
  signal encoders_inst_INENC_PROTOCOL_i : std_logic_vector(2 downto 0);
  signal encoders_inst_INENC_ENCODING_i : std_logic_vector(1 downto 0);
  signal encoders_inst_CLK_SRC_i : std_logic;
  signal encoders_inst_DELAY_COMP_i : std_logic_vector(15 downto 0);
  signal encoders_inst_INENC_BITS_i : std_logic_vector(7 downto 0);
  signal encoders_inst_LSB_DISCARD_i : std_logic_vector(4 downto 0);
  signal encoders_inst_MSB_DISCARD_i : std_logic_vector(4 downto 0);
  signal outenc_ctrl_inst_enable_from_bus : std_logic;
  signal outenc_ctrl_inst_a_from_bus : std_logic;
  signal outenc_ctrl_inst_b_from_bus : std_logic;
  signal outenc_ctrl_inst_z_from_bus : std_logic;
  signal outenc_ctrl_inst_data_from_bus : std_logic;
  signal outenc_ctrl_inst_val_from_bus : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_GENERATOR_ERROR : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_GENERATOR_ERROR_WSTB : std_logic;
  signal outenc_ctrl_inst_PROTOCOL : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_PROTOCOL_WSTB : std_logic;
  signal outenc_ctrl_inst_ENCODING : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_ENCODING_WSTB : std_logic;
  signal outenc_ctrl_inst_BITS : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_BITS_WSTB : std_logic;
  signal outenc_ctrl_inst_QPERIOD : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_QPERIOD_WSTB : std_logic;
  signal outenc_ctrl_inst_read_data_o : std_logic_vector(31 downto 0);
  signal outenc_ctrl_inst_read_ack_o : std_logic;
  signal outenc_ctrl_inst_write_ack_o : std_logic;
  signal inenc_ctrl_inst_clk_from_bus : std_logic;
  signal inenc_ctrl_inst_PROTOCOL : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_PROTOCOL_WSTB : std_logic;
  signal inenc_ctrl_inst_ENCODING : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_ENCODING_WSTB : std_logic;
  signal inenc_ctrl_inst_CLK_SRC : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_CLK_SRC_WSTB : std_logic;
  signal inenc_ctrl_inst_CLK_PERIOD : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_CLK_PERIOD_WSTB : std_logic;
  signal inenc_ctrl_inst_FRAME_PERIOD : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_FRAME_PERIOD_WSTB : std_logic;
  signal inenc_ctrl_inst_DELAY_COMP : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_DELAY_COMP_WSTB : std_logic;
  signal inenc_ctrl_inst_BITS : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_BITS_WSTB : std_logic;
  signal inenc_ctrl_inst_LSB_DISCARD : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_LSB_DISCARD_WSTB : std_logic;
  signal inenc_ctrl_inst_MSB_DISCARD : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_MSB_DISCARD_WSTB : std_logic;
  signal inenc_ctrl_inst_SETP : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_SETP_WSTB : std_logic;
  signal inenc_ctrl_inst_RST_ON_Z : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_RST_ON_Z_WSTB : std_logic;
  signal inenc_ctrl_inst_read_data_o : std_logic_vector(31 downto 0);
  signal inenc_ctrl_inst_read_ack_o : std_logic;
  signal inenc_ctrl_inst_write_ack_o : std_logic;
  signal encoders_inst_INENC_A_o : std_logic;
  signal encoders_inst_INENC_B_o : std_logic;
  signal encoders_inst_INENC_Z_o : std_logic;
  signal encoders_inst_INENC_DATA_o : std_logic;
  signal encoders_inst_clk_int_o : std_logic;
  signal encoders_inst_OUTENC_HEALTH_o : std_logic_vector(31 downto 0);
  signal encoders_inst_QSTATE_o : std_logic_vector(31 downto 0);
  signal encoders_inst_STATUS_o : std_logic_vector(31 downto 0);
  signal encoders_inst_INENC_HEALTH_o : std_logic_vector(31 downto 0);
  signal encoders_inst_HOMED_o : std_logic_vector(31 downto 0);
  signal encoders_inst_posn_o : std_logic_vector(31 downto 0);

  signal DCARD_TYPE : std_logic_vector(31 downto 0);
  signal reset : std_logic;
begin
  outenc_ctrl_inst : entity work.outenc_ctrl
    port map ( 
      reset_i => reset_i,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      enable_from_bus => outenc_ctrl_inst_enable_from_bus,
      a_from_bus => outenc_ctrl_inst_a_from_bus,
      b_from_bus => outenc_ctrl_inst_b_from_bus,
      z_from_bus => outenc_ctrl_inst_z_from_bus,
      data_from_bus => outenc_ctrl_inst_data_from_bus,
      val_from_bus => outenc_ctrl_inst_val_from_bus,
      GENERATOR_ERROR => outenc_ctrl_inst_GENERATOR_ERROR,
      GENERATOR_ERROR_WSTB => outenc_ctrl_inst_GENERATOR_ERROR_WSTB,
      PROTOCOL => outenc_ctrl_inst_PROTOCOL,
      PROTOCOL_WSTB => outenc_ctrl_inst_PROTOCOL_WSTB,
      ENCODING => outenc_ctrl_inst_ENCODING,
      ENCODING_WSTB => outenc_ctrl_inst_ENCODING_WSTB,
      BITS => outenc_ctrl_inst_BITS,
      BITS_WSTB => outenc_ctrl_inst_BITS_WSTB,
      QPERIOD => outenc_ctrl_inst_QPERIOD,
      QPERIOD_WSTB => outenc_ctrl_inst_QPERIOD_WSTB,
      HEALTH => encoders_inst_OUTENC_HEALTH_o,
      DCARD_TYPE => DCARD_TYPE,
      QSTATE => encoders_inst_QSTATE_o,
      read_strobe_i => OUTENC_read_strobe_i,
      read_address_i => read_address_i,
      read_data_o => outenc_ctrl_inst_read_data_o,
      read_ack_o => outenc_ctrl_inst_read_ack_o,
      write_strobe_i => OUTENC_write_strobe_i,
      write_address_i => write_address_i,
      write_data_i => write_data_i,
      write_ack_o => outenc_ctrl_inst_write_ack_o,
      clk_i => clk_i 
    );
  inenc_ctrl_inst : entity work.inenc_ctrl
    port map ( 
      reset_i => reset_i,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      clk_from_bus => inenc_ctrl_inst_clk_from_bus,
      PROTOCOL => inenc_ctrl_inst_PROTOCOL,
      PROTOCOL_WSTB => inenc_ctrl_inst_PROTOCOL_WSTB,
      ENCODING => inenc_ctrl_inst_ENCODING,
      ENCODING_WSTB => inenc_ctrl_inst_ENCODING_WSTB,
      CLK_SRC => inenc_ctrl_inst_CLK_SRC,
      CLK_SRC_WSTB => inenc_ctrl_inst_CLK_SRC_WSTB,
      CLK_PERIOD => inenc_ctrl_inst_CLK_PERIOD,
      CLK_PERIOD_WSTB => inenc_ctrl_inst_CLK_PERIOD_WSTB,
      FRAME_PERIOD => inenc_ctrl_inst_FRAME_PERIOD,
      FRAME_PERIOD_WSTB => inenc_ctrl_inst_FRAME_PERIOD_WSTB,
      DELAY_COMP => inenc_ctrl_inst_DELAY_COMP,
      DELAY_COMP_WSTB => inenc_ctrl_inst_DELAY_COMP_WSTB,
      BITS => inenc_ctrl_inst_BITS,
      BITS_WSTB => inenc_ctrl_inst_BITS_WSTB,
      LSB_DISCARD => inenc_ctrl_inst_LSB_DISCARD,
      LSB_DISCARD_WSTB => inenc_ctrl_inst_LSB_DISCARD_WSTB,
      MSB_DISCARD => inenc_ctrl_inst_MSB_DISCARD,
      MSB_DISCARD_WSTB => inenc_ctrl_inst_MSB_DISCARD_WSTB,
      SETP => inenc_ctrl_inst_SETP,
      SETP_WSTB => inenc_ctrl_inst_SETP_WSTB,
      RST_ON_Z => inenc_ctrl_inst_RST_ON_Z,
      RST_ON_Z_WSTB => inenc_ctrl_inst_RST_ON_Z_WSTB,
      HOMED => encoders_inst_HOMED_o,
      HEALTH => encoders_inst_INENC_HEALTH_o,
      DCARD_TYPE => DCARD_TYPE,
      read_strobe_i => INENC_read_strobe_i,
      read_address_i => read_address_i,
      read_data_o => inenc_ctrl_inst_read_data_o,
      read_ack_o => inenc_ctrl_inst_read_ack_o,
      write_strobe_i => INENC_write_strobe_i,
      write_address_i => write_address_i,
      write_data_i => write_data_i,
      write_ack_o => inenc_ctrl_inst_write_ack_o,
      clk_i => clk_i 
    );
  encoders_inst : entity work.encoders
    port map ( 
      reset_i => reset,
      a_ext_i => outenc_ctrl_inst_a_from_bus,
      b_ext_i => outenc_ctrl_inst_b_from_bus,
      z_ext_i => outenc_ctrl_inst_z_from_bus,
      data_ext_i => outenc_ctrl_inst_data_from_bus,
      posn_i => outenc_ctrl_inst_val_from_bus,
      enable_i => outenc_ctrl_inst_enable_from_bus,
      INENC_A_o => encoders_inst_INENC_A_o,
      INENC_B_o => encoders_inst_INENC_B_o,
      INENC_Z_o => encoders_inst_INENC_Z_o,
      INENC_DATA_o => encoders_inst_INENC_DATA_o,
      clk_out_ext_i => inenc_ctrl_inst_clk_from_bus,
      clk_int_o => encoders_inst_clk_int_o,
      Am0_pad_io => Am0_pad_io,
      Bm0_pad_io => Bm0_pad_io,
      Zm0_pad_io => Zm0_pad_io,
      As0_pad_io => As0_pad_io,
      Bs0_pad_io => Bs0_pad_io,
      Zs0_pad_io => Zs0_pad_io,
      GENERATOR_ERROR_i => encoders_inst_GENERATOR_ERROR_i,
      OUTENC_PROTOCOL_i => encoders_inst_OUTENC_PROTOCOL_i,
      OUTENC_ENCODING_i => encoders_inst_OUTENC_ENCODING_i,
      OUTENC_BITS_i => encoders_inst_OUTENC_BITS_i,
      QPERIOD_i => outenc_ctrl_inst_QPERIOD,
      QPERIOD_WSTB_i => outenc_ctrl_inst_QPERIOD_WSTB,
      OUTENC_HEALTH_o => encoders_inst_OUTENC_HEALTH_o,
      QSTATE_o => encoders_inst_QSTATE_o,
      DCARD_MODE_i => DCARD_MODE_i,
      INENC_PROTOCOL_i => encoders_inst_INENC_PROTOCOL_i,
      INENC_ENCODING_i => encoders_inst_INENC_ENCODING_i,
      CLK_SRC_i => encoders_inst_CLK_SRC_i,
      CLK_PERIOD_i => inenc_ctrl_inst_CLK_PERIOD,
      FRAME_PERIOD_i => inenc_ctrl_inst_FRAME_PERIOD,
      DELAY_COMP_i => encoders_inst_DELAY_COMP_i,
      INENC_BITS_i => encoders_inst_INENC_BITS_i,
      LSB_DISCARD_i => encoders_inst_LSB_DISCARD_i,
      MSB_DISCARD_i => encoders_inst_MSB_DISCARD_i,
      SETP_i => inenc_ctrl_inst_SETP,
      SETP_WSTB_i => inenc_ctrl_inst_SETP_WSTB,
      RST_ON_Z_i => inenc_ctrl_inst_RST_ON_Z,
      STATUS_o => encoders_inst_STATUS_o,
      INENC_HEALTH_o => encoders_inst_INENC_HEALTH_o,
      HOMED_o => encoders_inst_HOMED_o,
      posn_o => encoders_inst_posn_o,
      clk_i => clk_i 
    );
  DCARD_TYPE <= pkg_cat(pkg_stdLogicVector("00000000000000000000000000000"),pkg_extract(DCARD_MODE_i,3,1));
  INENC_PROTOCOL_o <= inenc_ctrl_inst_PROTOCOL;
  INENC_PROTOCOL_WSTB_o <= inenc_ctrl_inst_PROTOCOL_WSTB;
  OUTENC_PROTOCOL_o <= outenc_ctrl_inst_PROTOCOL;
  OUTENC_PROTOCOL_WSTB_o <= outenc_ctrl_inst_PROTOCOL_WSTB;
  OUTENC_CONN_OUT_o <= outenc_ctrl_inst_enable_from_bus;
  INENC_CONN_OUT_o <= pkg_extract(encoders_inst_STATUS_o,0);
  reset <= ((((((((reset_i or outenc_ctrl_inst_PROTOCOL_WSTB) or outenc_ctrl_inst_BITS_WSTB) or inenc_ctrl_inst_PROTOCOL_WSTB) or outenc_ctrl_inst_ENCODING_WSTB) or inenc_ctrl_inst_ENCODING_WSTB) or inenc_ctrl_inst_CLK_PERIOD_WSTB) or inenc_ctrl_inst_FRAME_PERIOD_WSTB) or inenc_ctrl_inst_BITS_WSTB);
  OUTENC_read_data_o <= outenc_ctrl_inst_read_data_o;
  OUTENC_read_ack_o <= outenc_ctrl_inst_read_ack_o;
  OUTENC_write_ack_o <= outenc_ctrl_inst_write_ack_o;
  INENC_read_data_o <= inenc_ctrl_inst_read_data_o;
  INENC_read_ack_o <= inenc_ctrl_inst_read_ack_o;
  INENC_write_ack_o <= inenc_ctrl_inst_write_ack_o;
  INENC_A_o <= encoders_inst_INENC_A_o;
  INENC_B_o <= encoders_inst_INENC_B_o;
  INENC_Z_o <= encoders_inst_INENC_Z_o;
  INENC_DATA_o <= encoders_inst_INENC_DATA_o;
  clk_int_o <= encoders_inst_clk_int_o;
  encoders_inst_GENERATOR_ERROR_i <= pkg_extract(outenc_ctrl_inst_GENERATOR_ERROR,0);
  encoders_inst_OUTENC_PROTOCOL_i <= pkg_extract(outenc_ctrl_inst_PROTOCOL,2,0);
  encoders_inst_OUTENC_ENCODING_i <= pkg_extract(outenc_ctrl_inst_ENCODING,1,0);
  encoders_inst_OUTENC_BITS_i <= pkg_extract(outenc_ctrl_inst_BITS,7,0);
  encoders_inst_INENC_PROTOCOL_i <= pkg_extract(inenc_ctrl_inst_PROTOCOL,2,0);
  encoders_inst_INENC_ENCODING_i <= pkg_extract(inenc_ctrl_inst_ENCODING,1,0);
  encoders_inst_CLK_SRC_i <= pkg_extract(inenc_ctrl_inst_CLK_SRC,0);
  encoders_inst_DELAY_COMP_i <= pkg_extract(inenc_ctrl_inst_DELAY_COMP,15,0);
  encoders_inst_INENC_BITS_i <= pkg_extract(inenc_ctrl_inst_BITS,7,0);
  encoders_inst_LSB_DISCARD_i <= pkg_extract(inenc_ctrl_inst_LSB_DISCARD,4,0);
  encoders_inst_MSB_DISCARD_i <= pkg_extract(inenc_ctrl_inst_MSB_DISCARD,4,0);
  posn_o <= encoders_inst_posn_o;
end arch;


--encoders_block_1 replaced by encoders_block


--encoders_block_2 replaced by encoders_block


--encoders_block_3 replaced by encoders_block

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.pkg_scala2hdl.all;
use work.all;
use work.pkg_enum.all;


entity encoders_top_core is
  port(
    reset_i : in std_logic;
    OUTENC_read_strobe_i : in std_logic;
    OUTENC_read_data_o : out std_logic_vector(31 downto 0);
    OUTENC_read_ack_o : out std_logic;
    OUTENC_write_strobe_i : in std_logic;
    OUTENC_write_ack_o : out std_logic;
    INENC_read_strobe_i : in std_logic;
    INENC_read_data_o : out std_logic_vector(31 downto 0);
    INENC_read_ack_o : out std_logic;
    INENC_write_strobe_i : in std_logic;
    INENC_write_ack_o : out std_logic;
    read_address_i : in std_logic_vector(9 downto 0);
    write_address_i : in std_logic_vector(9 downto 0);
    write_data_i : in std_logic_vector(31 downto 0);
    OUTENC_CONN_OUT_o : out std_logic_vector(3 downto 0);
    INENC_CONN_OUT_o : out std_logic_vector(3 downto 0);
    Am0_pad_io : inout std_logic_vector(3 downto 0);
    Bm0_pad_io : inout std_logic_vector(3 downto 0);
    Zm0_pad_io : inout std_logic_vector(3 downto 0);
    As0_pad_io : inout std_logic_vector(3 downto 0);
    Bs0_pad_io : inout std_logic_vector(3 downto 0);
    Zs0_pad_io : inout std_logic_vector(3 downto 0);
    clk_int_o : out std_logic_vector(3 downto 0);
    inenc_a_o : out std_logic_vector(3 downto 0);
    inenc_b_o : out std_logic_vector(3 downto 0);
    inenc_z_o : out std_logic_vector(3 downto 0);
    inenc_data_o : out std_logic_vector(3 downto 0);
    bit_bus_i : in std_logic_vector(127 downto 0);
    pos_bus_i_0 : in std_logic_vector(31 downto 0);
    pos_bus_i_1 : in std_logic_vector(31 downto 0);
    pos_bus_i_2 : in std_logic_vector(31 downto 0);
    pos_bus_i_3 : in std_logic_vector(31 downto 0);
    pos_bus_i_4 : in std_logic_vector(31 downto 0);
    pos_bus_i_5 : in std_logic_vector(31 downto 0);
    pos_bus_i_6 : in std_logic_vector(31 downto 0);
    pos_bus_i_7 : in std_logic_vector(31 downto 0);
    pos_bus_i_8 : in std_logic_vector(31 downto 0);
    pos_bus_i_9 : in std_logic_vector(31 downto 0);
    pos_bus_i_10 : in std_logic_vector(31 downto 0);
    pos_bus_i_11 : in std_logic_vector(31 downto 0);
    pos_bus_i_12 : in std_logic_vector(31 downto 0);
    pos_bus_i_13 : in std_logic_vector(31 downto 0);
    pos_bus_i_14 : in std_logic_vector(31 downto 0);
    pos_bus_i_15 : in std_logic_vector(31 downto 0);
    pos_bus_i_16 : in std_logic_vector(31 downto 0);
    pos_bus_i_17 : in std_logic_vector(31 downto 0);
    pos_bus_i_18 : in std_logic_vector(31 downto 0);
    pos_bus_i_19 : in std_logic_vector(31 downto 0);
    pos_bus_i_20 : in std_logic_vector(31 downto 0);
    pos_bus_i_21 : in std_logic_vector(31 downto 0);
    pos_bus_i_22 : in std_logic_vector(31 downto 0);
    pos_bus_i_23 : in std_logic_vector(31 downto 0);
    pos_bus_i_24 : in std_logic_vector(31 downto 0);
    pos_bus_i_25 : in std_logic_vector(31 downto 0);
    pos_bus_i_26 : in std_logic_vector(31 downto 0);
    pos_bus_i_27 : in std_logic_vector(31 downto 0);
    pos_bus_i_28 : in std_logic_vector(31 downto 0);
    pos_bus_i_29 : in std_logic_vector(31 downto 0);
    pos_bus_i_30 : in std_logic_vector(31 downto 0);
    pos_bus_i_31 : in std_logic_vector(31 downto 0);
    DCARD_MODE_i_0 : in std_logic_vector(31 downto 0);
    DCARD_MODE_i_1 : in std_logic_vector(31 downto 0);
    DCARD_MODE_i_2 : in std_logic_vector(31 downto 0);
    DCARD_MODE_i_3 : in std_logic_vector(31 downto 0);
    posn_o_0 : out std_logic_vector(31 downto 0);
    posn_o_1 : out std_logic_vector(31 downto 0);
    posn_o_2 : out std_logic_vector(31 downto 0);
    posn_o_3 : out std_logic_vector(31 downto 0);
    OUTENC_PROTOCOL_o_0 : out std_logic_vector(31 downto 0);
    OUTENC_PROTOCOL_o_1 : out std_logic_vector(31 downto 0);
    OUTENC_PROTOCOL_o_2 : out std_logic_vector(31 downto 0);
    OUTENC_PROTOCOL_o_3 : out std_logic_vector(31 downto 0);
    OUTENC_PROTOCOL_WSTB_o : out std_logic_vector(3 downto 0);
    INENC_PROTOCOL_o_0 : out std_logic_vector(31 downto 0);
    INENC_PROTOCOL_o_1 : out std_logic_vector(31 downto 0);
    INENC_PROTOCOL_o_2 : out std_logic_vector(31 downto 0);
    INENC_PROTOCOL_o_3 : out std_logic_vector(31 downto 0);
    INENC_PROTOCOL_WSTB_o : out std_logic_vector(3 downto 0);
    clk_i : in std_logic
  );

end encoders_top_core;

architecture arch of encoders_top_core is
  signal encoders_block_4_OUTENC_read_strobe_i : std_logic;
  signal encoders_block_4_OUTENC_write_strobe_i : std_logic;
  signal encoders_block_4_INENC_read_strobe_i : std_logic;
  signal encoders_block_4_INENC_write_strobe_i : std_logic;
  signal encoders_block_4_read_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_4_write_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_5_OUTENC_read_strobe_i : std_logic;
  signal encoders_block_5_OUTENC_write_strobe_i : std_logic;
  signal encoders_block_5_INENC_read_strobe_i : std_logic;
  signal encoders_block_5_INENC_write_strobe_i : std_logic;
  signal encoders_block_5_read_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_5_write_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_6_OUTENC_read_strobe_i : std_logic;
  signal encoders_block_6_OUTENC_write_strobe_i : std_logic;
  signal encoders_block_6_INENC_read_strobe_i : std_logic;
  signal encoders_block_6_INENC_write_strobe_i : std_logic;
  signal encoders_block_6_read_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_6_write_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_7_OUTENC_read_strobe_i : std_logic;
  signal encoders_block_7_OUTENC_write_strobe_i : std_logic;
  signal encoders_block_7_INENC_read_strobe_i : std_logic;
  signal encoders_block_7_INENC_write_strobe_i : std_logic;
  signal encoders_block_7_read_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_7_write_address_i : std_logic_vector(5 downto 0);
  signal encoders_block_4_OUTENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_4_OUTENC_read_ack_o : std_logic;
  signal encoders_block_4_OUTENC_write_ack_o : std_logic;
  signal encoders_block_4_INENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_4_INENC_read_ack_o : std_logic;
  signal encoders_block_4_INENC_write_ack_o : std_logic;
  signal encoders_block_4_INENC_A_o : std_logic;
  signal encoders_block_4_INENC_B_o : std_logic;
  signal encoders_block_4_INENC_Z_o : std_logic;
  signal encoders_block_4_INENC_DATA_o : std_logic;
  signal encoders_block_4_OUTENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_4_OUTENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_4_INENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_4_INENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_4_OUTENC_CONN_OUT_o : std_logic;
  signal encoders_block_4_INENC_CONN_OUT_o : std_logic;
  signal encoders_block_4_clk_int_o : std_logic;
  signal encoders_block_4_posn_o : std_logic_vector(31 downto 0);
  signal encoders_block_5_OUTENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_5_OUTENC_read_ack_o : std_logic;
  signal encoders_block_5_OUTENC_write_ack_o : std_logic;
  signal encoders_block_5_INENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_5_INENC_read_ack_o : std_logic;
  signal encoders_block_5_INENC_write_ack_o : std_logic;
  signal encoders_block_5_INENC_A_o : std_logic;
  signal encoders_block_5_INENC_B_o : std_logic;
  signal encoders_block_5_INENC_Z_o : std_logic;
  signal encoders_block_5_INENC_DATA_o : std_logic;
  signal encoders_block_5_OUTENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_5_OUTENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_5_INENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_5_INENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_5_OUTENC_CONN_OUT_o : std_logic;
  signal encoders_block_5_INENC_CONN_OUT_o : std_logic;
  signal encoders_block_5_clk_int_o : std_logic;
  signal encoders_block_5_posn_o : std_logic_vector(31 downto 0);
  signal encoders_block_6_OUTENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_6_OUTENC_read_ack_o : std_logic;
  signal encoders_block_6_OUTENC_write_ack_o : std_logic;
  signal encoders_block_6_INENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_6_INENC_read_ack_o : std_logic;
  signal encoders_block_6_INENC_write_ack_o : std_logic;
  signal encoders_block_6_INENC_A_o : std_logic;
  signal encoders_block_6_INENC_B_o : std_logic;
  signal encoders_block_6_INENC_Z_o : std_logic;
  signal encoders_block_6_INENC_DATA_o : std_logic;
  signal encoders_block_6_OUTENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_6_OUTENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_6_INENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_6_INENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_6_OUTENC_CONN_OUT_o : std_logic;
  signal encoders_block_6_INENC_CONN_OUT_o : std_logic;
  signal encoders_block_6_clk_int_o : std_logic;
  signal encoders_block_6_posn_o : std_logic_vector(31 downto 0);
  signal encoders_block_7_OUTENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_7_OUTENC_read_ack_o : std_logic;
  signal encoders_block_7_OUTENC_write_ack_o : std_logic;
  signal encoders_block_7_INENC_read_data_o : std_logic_vector(31 downto 0);
  signal encoders_block_7_INENC_read_ack_o : std_logic;
  signal encoders_block_7_INENC_write_ack_o : std_logic;
  signal encoders_block_7_INENC_A_o : std_logic;
  signal encoders_block_7_INENC_B_o : std_logic;
  signal encoders_block_7_INENC_Z_o : std_logic;
  signal encoders_block_7_INENC_DATA_o : std_logic;
  signal encoders_block_7_OUTENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_7_OUTENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_7_INENC_PROTOCOL_o : std_logic_vector(31 downto 0);
  signal encoders_block_7_INENC_PROTOCOL_WSTB_o : std_logic;
  signal encoders_block_7_OUTENC_CONN_OUT_o : std_logic;
  signal encoders_block_7_INENC_CONN_OUT_o : std_logic;
  signal encoders_block_7_clk_int_o : std_logic;
  signal encoders_block_7_posn_o : std_logic_vector(31 downto 0);
  signal zz_OUTENC_read_data_o : std_logic_vector(31 downto 0);
  signal zz_OUTENC_read_data_o_1 : unsigned(1 downto 0);
  signal zz_INENC_read_data_o : std_logic_vector(31 downto 0);
  signal zz_INENC_read_data_o_1 : unsigned(1 downto 0);

  signal OUTENC_read_ack : std_logic_vector(3 downto 0);
  signal OUTENC_write_ack : std_logic_vector(3 downto 0);
  signal INENC_read_ack : std_logic_vector(3 downto 0);
  signal INENC_write_ack : std_logic_vector(3 downto 0);
  signal OUTENC_read_data_0 : std_logic_vector(31 downto 0);
  signal OUTENC_read_data_1 : std_logic_vector(31 downto 0);
  signal OUTENC_read_data_2 : std_logic_vector(31 downto 0);
  signal OUTENC_read_data_3 : std_logic_vector(31 downto 0);
  signal INENC_read_data_0 : std_logic_vector(31 downto 0);
  signal INENC_read_data_1 : std_logic_vector(31 downto 0);
  signal INENC_read_data_2 : std_logic_vector(31 downto 0);
  signal INENC_read_data_3 : std_logic_vector(31 downto 0);
  signal readIdx : unsigned(3 downto 0);
  signal zz_OUTENC_read_strobe_i : std_logic;
  signal zz_OUTENC_write_strobe_i : std_logic;
  signal zz_OUTENC_read_strobe_i_1 : std_logic;
  signal zz_OUTENC_write_strobe_i_1 : std_logic;
  signal zz_OUTENC_read_strobe_i_2 : std_logic;
  signal zz_OUTENC_write_strobe_i_2 : std_logic;
  signal zz_OUTENC_read_strobe_i_3 : std_logic;
  signal zz_OUTENC_write_strobe_i_3 : std_logic;
begin
  zz_OUTENC_read_data_o_1 <= pkg_resize(readIdx,2);
  zz_INENC_read_data_o_1 <= pkg_resize(readIdx,2);
  encoders_block_4 : entity work.encoders_block
    port map ( 
      reset_i => reset_i,
      OUTENC_read_strobe_i => encoders_block_4_OUTENC_read_strobe_i,
      OUTENC_read_data_o => encoders_block_4_OUTENC_read_data_o,
      OUTENC_read_ack_o => encoders_block_4_OUTENC_read_ack_o,
      OUTENC_write_strobe_i => encoders_block_4_OUTENC_write_strobe_i,
      OUTENC_write_ack_o => encoders_block_4_OUTENC_write_ack_o,
      INENC_read_strobe_i => encoders_block_4_INENC_read_strobe_i,
      INENC_read_data_o => encoders_block_4_INENC_read_data_o,
      INENC_read_ack_o => encoders_block_4_INENC_read_ack_o,
      INENC_write_strobe_i => encoders_block_4_INENC_write_strobe_i,
      INENC_write_ack_o => encoders_block_4_INENC_write_ack_o,
      read_address_i => encoders_block_4_read_address_i,
      write_address_i => encoders_block_4_write_address_i,
      write_data_i => write_data_i,
      INENC_A_o => encoders_block_4_INENC_A_o,
      INENC_B_o => encoders_block_4_INENC_B_o,
      INENC_Z_o => encoders_block_4_INENC_Z_o,
      INENC_DATA_o => encoders_block_4_INENC_DATA_o,
      OUTENC_PROTOCOL_o => encoders_block_4_OUTENC_PROTOCOL_o,
      OUTENC_PROTOCOL_WSTB_o => encoders_block_4_OUTENC_PROTOCOL_WSTB_o,
      INENC_PROTOCOL_o => encoders_block_4_INENC_PROTOCOL_o,
      INENC_PROTOCOL_WSTB_o => encoders_block_4_INENC_PROTOCOL_WSTB_o,
      OUTENC_CONN_OUT_o => encoders_block_4_OUTENC_CONN_OUT_o,
      INENC_CONN_OUT_o => encoders_block_4_INENC_CONN_OUT_o,
      clk_int_o => encoders_block_4_clk_int_o,
      Am0_pad_io => Am0_pad_io(0),
      Bm0_pad_io => Bm0_pad_io(0),
      Zm0_pad_io => Zm0_pad_io(0),
      As0_pad_io => As0_pad_io(0),
      Bs0_pad_io => Bs0_pad_io(0),
      Zs0_pad_io => Zs0_pad_io(0),
      DCARD_MODE_i => DCARD_MODE_i_0,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      posn_o => encoders_block_4_posn_o,
      clk_i => clk_i 
    );
  encoders_block_5 : entity work.encoders_block
    port map ( 
      reset_i => reset_i,
      OUTENC_read_strobe_i => encoders_block_5_OUTENC_read_strobe_i,
      OUTENC_read_data_o => encoders_block_5_OUTENC_read_data_o,
      OUTENC_read_ack_o => encoders_block_5_OUTENC_read_ack_o,
      OUTENC_write_strobe_i => encoders_block_5_OUTENC_write_strobe_i,
      OUTENC_write_ack_o => encoders_block_5_OUTENC_write_ack_o,
      INENC_read_strobe_i => encoders_block_5_INENC_read_strobe_i,
      INENC_read_data_o => encoders_block_5_INENC_read_data_o,
      INENC_read_ack_o => encoders_block_5_INENC_read_ack_o,
      INENC_write_strobe_i => encoders_block_5_INENC_write_strobe_i,
      INENC_write_ack_o => encoders_block_5_INENC_write_ack_o,
      read_address_i => encoders_block_5_read_address_i,
      write_address_i => encoders_block_5_write_address_i,
      write_data_i => write_data_i,
      INENC_A_o => encoders_block_5_INENC_A_o,
      INENC_B_o => encoders_block_5_INENC_B_o,
      INENC_Z_o => encoders_block_5_INENC_Z_o,
      INENC_DATA_o => encoders_block_5_INENC_DATA_o,
      OUTENC_PROTOCOL_o => encoders_block_5_OUTENC_PROTOCOL_o,
      OUTENC_PROTOCOL_WSTB_o => encoders_block_5_OUTENC_PROTOCOL_WSTB_o,
      INENC_PROTOCOL_o => encoders_block_5_INENC_PROTOCOL_o,
      INENC_PROTOCOL_WSTB_o => encoders_block_5_INENC_PROTOCOL_WSTB_o,
      OUTENC_CONN_OUT_o => encoders_block_5_OUTENC_CONN_OUT_o,
      INENC_CONN_OUT_o => encoders_block_5_INENC_CONN_OUT_o,
      clk_int_o => encoders_block_5_clk_int_o,
      Am0_pad_io => Am0_pad_io(1),
      Bm0_pad_io => Bm0_pad_io(1),
      Zm0_pad_io => Zm0_pad_io(1),
      As0_pad_io => As0_pad_io(1),
      Bs0_pad_io => Bs0_pad_io(1),
      Zs0_pad_io => Zs0_pad_io(1),
      DCARD_MODE_i => DCARD_MODE_i_1,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      posn_o => encoders_block_5_posn_o,
      clk_i => clk_i 
    );
  encoders_block_6 : entity work.encoders_block
    port map ( 
      reset_i => reset_i,
      OUTENC_read_strobe_i => encoders_block_6_OUTENC_read_strobe_i,
      OUTENC_read_data_o => encoders_block_6_OUTENC_read_data_o,
      OUTENC_read_ack_o => encoders_block_6_OUTENC_read_ack_o,
      OUTENC_write_strobe_i => encoders_block_6_OUTENC_write_strobe_i,
      OUTENC_write_ack_o => encoders_block_6_OUTENC_write_ack_o,
      INENC_read_strobe_i => encoders_block_6_INENC_read_strobe_i,
      INENC_read_data_o => encoders_block_6_INENC_read_data_o,
      INENC_read_ack_o => encoders_block_6_INENC_read_ack_o,
      INENC_write_strobe_i => encoders_block_6_INENC_write_strobe_i,
      INENC_write_ack_o => encoders_block_6_INENC_write_ack_o,
      read_address_i => encoders_block_6_read_address_i,
      write_address_i => encoders_block_6_write_address_i,
      write_data_i => write_data_i,
      INENC_A_o => encoders_block_6_INENC_A_o,
      INENC_B_o => encoders_block_6_INENC_B_o,
      INENC_Z_o => encoders_block_6_INENC_Z_o,
      INENC_DATA_o => encoders_block_6_INENC_DATA_o,
      OUTENC_PROTOCOL_o => encoders_block_6_OUTENC_PROTOCOL_o,
      OUTENC_PROTOCOL_WSTB_o => encoders_block_6_OUTENC_PROTOCOL_WSTB_o,
      INENC_PROTOCOL_o => encoders_block_6_INENC_PROTOCOL_o,
      INENC_PROTOCOL_WSTB_o => encoders_block_6_INENC_PROTOCOL_WSTB_o,
      OUTENC_CONN_OUT_o => encoders_block_6_OUTENC_CONN_OUT_o,
      INENC_CONN_OUT_o => encoders_block_6_INENC_CONN_OUT_o,
      clk_int_o => encoders_block_6_clk_int_o,
      Am0_pad_io => Am0_pad_io(2),
      Bm0_pad_io => Bm0_pad_io(2),
      Zm0_pad_io => Zm0_pad_io(2),
      As0_pad_io => As0_pad_io(2),
      Bs0_pad_io => Bs0_pad_io(2),
      Zs0_pad_io => Zs0_pad_io(2),
      DCARD_MODE_i => DCARD_MODE_i_2,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      posn_o => encoders_block_6_posn_o,
      clk_i => clk_i 
    );
  encoders_block_7 : entity work.encoders_block
    port map ( 
      reset_i => reset_i,
      OUTENC_read_strobe_i => encoders_block_7_OUTENC_read_strobe_i,
      OUTENC_read_data_o => encoders_block_7_OUTENC_read_data_o,
      OUTENC_read_ack_o => encoders_block_7_OUTENC_read_ack_o,
      OUTENC_write_strobe_i => encoders_block_7_OUTENC_write_strobe_i,
      OUTENC_write_ack_o => encoders_block_7_OUTENC_write_ack_o,
      INENC_read_strobe_i => encoders_block_7_INENC_read_strobe_i,
      INENC_read_data_o => encoders_block_7_INENC_read_data_o,
      INENC_read_ack_o => encoders_block_7_INENC_read_ack_o,
      INENC_write_strobe_i => encoders_block_7_INENC_write_strobe_i,
      INENC_write_ack_o => encoders_block_7_INENC_write_ack_o,
      read_address_i => encoders_block_7_read_address_i,
      write_address_i => encoders_block_7_write_address_i,
      write_data_i => write_data_i,
      INENC_A_o => encoders_block_7_INENC_A_o,
      INENC_B_o => encoders_block_7_INENC_B_o,
      INENC_Z_o => encoders_block_7_INENC_Z_o,
      INENC_DATA_o => encoders_block_7_INENC_DATA_o,
      OUTENC_PROTOCOL_o => encoders_block_7_OUTENC_PROTOCOL_o,
      OUTENC_PROTOCOL_WSTB_o => encoders_block_7_OUTENC_PROTOCOL_WSTB_o,
      INENC_PROTOCOL_o => encoders_block_7_INENC_PROTOCOL_o,
      INENC_PROTOCOL_WSTB_o => encoders_block_7_INENC_PROTOCOL_WSTB_o,
      OUTENC_CONN_OUT_o => encoders_block_7_OUTENC_CONN_OUT_o,
      INENC_CONN_OUT_o => encoders_block_7_INENC_CONN_OUT_o,
      clk_int_o => encoders_block_7_clk_int_o,
      Am0_pad_io => Am0_pad_io(3),
      Bm0_pad_io => Bm0_pad_io(3),
      Zm0_pad_io => Zm0_pad_io(3),
      As0_pad_io => As0_pad_io(3),
      Bs0_pad_io => Bs0_pad_io(3),
      Zs0_pad_io => Zs0_pad_io(3),
      DCARD_MODE_i => DCARD_MODE_i_3,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i_0,
      pos_bus_i_1 => pos_bus_i_1,
      pos_bus_i_2 => pos_bus_i_2,
      pos_bus_i_3 => pos_bus_i_3,
      pos_bus_i_4 => pos_bus_i_4,
      pos_bus_i_5 => pos_bus_i_5,
      pos_bus_i_6 => pos_bus_i_6,
      pos_bus_i_7 => pos_bus_i_7,
      pos_bus_i_8 => pos_bus_i_8,
      pos_bus_i_9 => pos_bus_i_9,
      pos_bus_i_10 => pos_bus_i_10,
      pos_bus_i_11 => pos_bus_i_11,
      pos_bus_i_12 => pos_bus_i_12,
      pos_bus_i_13 => pos_bus_i_13,
      pos_bus_i_14 => pos_bus_i_14,
      pos_bus_i_15 => pos_bus_i_15,
      pos_bus_i_16 => pos_bus_i_16,
      pos_bus_i_17 => pos_bus_i_17,
      pos_bus_i_18 => pos_bus_i_18,
      pos_bus_i_19 => pos_bus_i_19,
      pos_bus_i_20 => pos_bus_i_20,
      pos_bus_i_21 => pos_bus_i_21,
      pos_bus_i_22 => pos_bus_i_22,
      pos_bus_i_23 => pos_bus_i_23,
      pos_bus_i_24 => pos_bus_i_24,
      pos_bus_i_25 => pos_bus_i_25,
      pos_bus_i_26 => pos_bus_i_26,
      pos_bus_i_27 => pos_bus_i_27,
      pos_bus_i_28 => pos_bus_i_28,
      pos_bus_i_29 => pos_bus_i_29,
      pos_bus_i_30 => pos_bus_i_30,
      pos_bus_i_31 => pos_bus_i_31,
      posn_o => encoders_block_7_posn_o,
      clk_i => clk_i 
    );
  process(zz_OUTENC_read_data_o_1,OUTENC_read_data_0,OUTENC_read_data_1,OUTENC_read_data_2,OUTENC_read_data_3)
  begin
    case zz_OUTENC_read_data_o_1 is
      when "00" =>
        zz_OUTENC_read_data_o <= OUTENC_read_data_0;
      when "01" =>
        zz_OUTENC_read_data_o <= OUTENC_read_data_1;
      when "10" =>
        zz_OUTENC_read_data_o <= OUTENC_read_data_2;
      when others =>
        zz_OUTENC_read_data_o <= OUTENC_read_data_3;
    end case;
  end process;

  process(zz_INENC_read_data_o_1,INENC_read_data_0,INENC_read_data_1,INENC_read_data_2,INENC_read_data_3)
  begin
    case zz_INENC_read_data_o_1 is
      when "00" =>
        zz_INENC_read_data_o <= INENC_read_data_0;
      when "01" =>
        zz_INENC_read_data_o <= INENC_read_data_1;
      when "10" =>
        zz_INENC_read_data_o <= INENC_read_data_2;
      when others =>
        zz_INENC_read_data_o <= INENC_read_data_3;
    end case;
  end process;

  OUTENC_write_ack_o <= pkg_toStdLogic(OUTENC_write_ack /= pkg_stdLogicVector("0000"));
  OUTENC_read_ack_o <= pkg_toStdLogic(OUTENC_read_ack /= pkg_stdLogicVector("0000"));
  INENC_write_ack_o <= pkg_toStdLogic(INENC_write_ack /= pkg_stdLogicVector("0000"));
  INENC_read_ack_o <= pkg_toStdLogic(INENC_read_ack /= pkg_stdLogicVector("0000"));
  readIdx <= unsigned(pkg_extract(read_address_i,9,6));
  OUTENC_read_data_o <= zz_OUTENC_read_data_o;
  INENC_read_data_o <= zz_INENC_read_data_o;
  zz_OUTENC_read_strobe_i <= pkg_toStdLogic(pkg_extract(read_address_i,9,6) = pkg_stdLogicVector("0000"));
  zz_OUTENC_write_strobe_i <= pkg_toStdLogic(pkg_extract(write_address_i,9,6) = pkg_stdLogicVector("0000"));
  encoders_block_4_OUTENC_read_strobe_i <= (zz_OUTENC_read_strobe_i and OUTENC_read_strobe_i);
  OUTENC_read_data_0 <= encoders_block_4_OUTENC_read_data_o;
  process(encoders_block_4_OUTENC_read_ack_o,encoders_block_5_OUTENC_read_ack_o,encoders_block_6_OUTENC_read_ack_o,encoders_block_7_OUTENC_read_ack_o)
  begin
    OUTENC_read_ack(0) <= encoders_block_4_OUTENC_read_ack_o;
    OUTENC_read_ack(1) <= encoders_block_5_OUTENC_read_ack_o;
    OUTENC_read_ack(2) <= encoders_block_6_OUTENC_read_ack_o;
    OUTENC_read_ack(3) <= encoders_block_7_OUTENC_read_ack_o;
  end process;

  encoders_block_4_OUTENC_write_strobe_i <= (zz_OUTENC_write_strobe_i and OUTENC_write_strobe_i);
  process(encoders_block_4_OUTENC_write_ack_o,encoders_block_5_OUTENC_write_ack_o,encoders_block_6_OUTENC_write_ack_o,encoders_block_7_OUTENC_write_ack_o)
  begin
    OUTENC_write_ack(0) <= encoders_block_4_OUTENC_write_ack_o;
    OUTENC_write_ack(1) <= encoders_block_5_OUTENC_write_ack_o;
    OUTENC_write_ack(2) <= encoders_block_6_OUTENC_write_ack_o;
    OUTENC_write_ack(3) <= encoders_block_7_OUTENC_write_ack_o;
  end process;

  encoders_block_4_INENC_read_strobe_i <= (zz_OUTENC_read_strobe_i and INENC_read_strobe_i);
  INENC_read_data_0 <= encoders_block_4_INENC_read_data_o;
  process(encoders_block_4_INENC_read_ack_o,encoders_block_5_INENC_read_ack_o,encoders_block_6_INENC_read_ack_o,encoders_block_7_INENC_read_ack_o)
  begin
    INENC_read_ack(0) <= encoders_block_4_INENC_read_ack_o;
    INENC_read_ack(1) <= encoders_block_5_INENC_read_ack_o;
    INENC_read_ack(2) <= encoders_block_6_INENC_read_ack_o;
    INENC_read_ack(3) <= encoders_block_7_INENC_read_ack_o;
  end process;

  encoders_block_4_INENC_write_strobe_i <= (zz_OUTENC_write_strobe_i and INENC_write_strobe_i);
  process(encoders_block_4_INENC_write_ack_o,encoders_block_5_INENC_write_ack_o,encoders_block_6_INENC_write_ack_o,encoders_block_7_INENC_write_ack_o)
  begin
    INENC_write_ack(0) <= encoders_block_4_INENC_write_ack_o;
    INENC_write_ack(1) <= encoders_block_5_INENC_write_ack_o;
    INENC_write_ack(2) <= encoders_block_6_INENC_write_ack_o;
    INENC_write_ack(3) <= encoders_block_7_INENC_write_ack_o;
  end process;

  encoders_block_4_read_address_i <= pkg_extract(read_address_i,5,0);
  encoders_block_4_write_address_i <= pkg_extract(write_address_i,5,0);
  process(encoders_block_4_OUTENC_CONN_OUT_o,encoders_block_5_OUTENC_CONN_OUT_o,encoders_block_6_OUTENC_CONN_OUT_o,encoders_block_7_OUTENC_CONN_OUT_o)
  begin
    OUTENC_CONN_OUT_o(0) <= encoders_block_4_OUTENC_CONN_OUT_o;
    OUTENC_CONN_OUT_o(1) <= encoders_block_5_OUTENC_CONN_OUT_o;
    OUTENC_CONN_OUT_o(2) <= encoders_block_6_OUTENC_CONN_OUT_o;
    OUTENC_CONN_OUT_o(3) <= encoders_block_7_OUTENC_CONN_OUT_o;
  end process;

  process(encoders_block_4_INENC_CONN_OUT_o,encoders_block_5_INENC_CONN_OUT_o,encoders_block_6_INENC_CONN_OUT_o,encoders_block_7_INENC_CONN_OUT_o)
  begin
    INENC_CONN_OUT_o(0) <= encoders_block_4_INENC_CONN_OUT_o;
    INENC_CONN_OUT_o(1) <= encoders_block_5_INENC_CONN_OUT_o;
    INENC_CONN_OUT_o(2) <= encoders_block_6_INENC_CONN_OUT_o;
    INENC_CONN_OUT_o(3) <= encoders_block_7_INENC_CONN_OUT_o;
  end process;

  process(encoders_block_4_clk_int_o,encoders_block_5_clk_int_o,encoders_block_6_clk_int_o,encoders_block_7_clk_int_o)
  begin
    clk_int_o(0) <= encoders_block_4_clk_int_o;
    clk_int_o(1) <= encoders_block_5_clk_int_o;
    clk_int_o(2) <= encoders_block_6_clk_int_o;
    clk_int_o(3) <= encoders_block_7_clk_int_o;
  end process;

  process(encoders_block_4_INENC_A_o,encoders_block_5_INENC_A_o,encoders_block_6_INENC_A_o,encoders_block_7_INENC_A_o)
  begin
    inenc_a_o(0) <= encoders_block_4_INENC_A_o;
    inenc_a_o(1) <= encoders_block_5_INENC_A_o;
    inenc_a_o(2) <= encoders_block_6_INENC_A_o;
    inenc_a_o(3) <= encoders_block_7_INENC_A_o;
  end process;

  process(encoders_block_4_INENC_B_o,encoders_block_5_INENC_B_o,encoders_block_6_INENC_B_o,encoders_block_7_INENC_B_o)
  begin
    inenc_b_o(0) <= encoders_block_4_INENC_B_o;
    inenc_b_o(1) <= encoders_block_5_INENC_B_o;
    inenc_b_o(2) <= encoders_block_6_INENC_B_o;
    inenc_b_o(3) <= encoders_block_7_INENC_B_o;
  end process;

  process(encoders_block_4_INENC_Z_o,encoders_block_5_INENC_Z_o,encoders_block_6_INENC_Z_o,encoders_block_7_INENC_Z_o)
  begin
    inenc_z_o(0) <= encoders_block_4_INENC_Z_o;
    inenc_z_o(1) <= encoders_block_5_INENC_Z_o;
    inenc_z_o(2) <= encoders_block_6_INENC_Z_o;
    inenc_z_o(3) <= encoders_block_7_INENC_Z_o;
  end process;

  process(encoders_block_4_INENC_DATA_o,encoders_block_5_INENC_DATA_o,encoders_block_6_INENC_DATA_o,encoders_block_7_INENC_DATA_o)
  begin
    inenc_data_o(0) <= encoders_block_4_INENC_DATA_o;
    inenc_data_o(1) <= encoders_block_5_INENC_DATA_o;
    inenc_data_o(2) <= encoders_block_6_INENC_DATA_o;
    inenc_data_o(3) <= encoders_block_7_INENC_DATA_o;
  end process;

  OUTENC_PROTOCOL_o_0 <= encoders_block_4_OUTENC_PROTOCOL_o;
  process(encoders_block_4_OUTENC_PROTOCOL_WSTB_o,encoders_block_5_OUTENC_PROTOCOL_WSTB_o,encoders_block_6_OUTENC_PROTOCOL_WSTB_o,encoders_block_7_OUTENC_PROTOCOL_WSTB_o)
  begin
    OUTENC_PROTOCOL_WSTB_o(0) <= encoders_block_4_OUTENC_PROTOCOL_WSTB_o;
    OUTENC_PROTOCOL_WSTB_o(1) <= encoders_block_5_OUTENC_PROTOCOL_WSTB_o;
    OUTENC_PROTOCOL_WSTB_o(2) <= encoders_block_6_OUTENC_PROTOCOL_WSTB_o;
    OUTENC_PROTOCOL_WSTB_o(3) <= encoders_block_7_OUTENC_PROTOCOL_WSTB_o;
  end process;

  INENC_PROTOCOL_o_0 <= encoders_block_4_INENC_PROTOCOL_o;
  process(encoders_block_4_INENC_PROTOCOL_WSTB_o,encoders_block_5_INENC_PROTOCOL_WSTB_o,encoders_block_6_INENC_PROTOCOL_WSTB_o,encoders_block_7_INENC_PROTOCOL_WSTB_o)
  begin
    INENC_PROTOCOL_WSTB_o(0) <= encoders_block_4_INENC_PROTOCOL_WSTB_o;
    INENC_PROTOCOL_WSTB_o(1) <= encoders_block_5_INENC_PROTOCOL_WSTB_o;
    INENC_PROTOCOL_WSTB_o(2) <= encoders_block_6_INENC_PROTOCOL_WSTB_o;
    INENC_PROTOCOL_WSTB_o(3) <= encoders_block_7_INENC_PROTOCOL_WSTB_o;
  end process;

  posn_o_0 <= encoders_block_4_posn_o;
  zz_OUTENC_read_strobe_i_1 <= pkg_toStdLogic(pkg_extract(read_address_i,9,6) = pkg_stdLogicVector("0001"));
  zz_OUTENC_write_strobe_i_1 <= pkg_toStdLogic(pkg_extract(write_address_i,9,6) = pkg_stdLogicVector("0001"));
  encoders_block_5_OUTENC_read_strobe_i <= (zz_OUTENC_read_strobe_i_1 and OUTENC_read_strobe_i);
  OUTENC_read_data_1 <= encoders_block_5_OUTENC_read_data_o;
  encoders_block_5_OUTENC_write_strobe_i <= (zz_OUTENC_write_strobe_i_1 and OUTENC_write_strobe_i);
  encoders_block_5_INENC_read_strobe_i <= (zz_OUTENC_read_strobe_i_1 and INENC_read_strobe_i);
  INENC_read_data_1 <= encoders_block_5_INENC_read_data_o;
  encoders_block_5_INENC_write_strobe_i <= (zz_OUTENC_write_strobe_i_1 and INENC_write_strobe_i);
  encoders_block_5_read_address_i <= pkg_extract(read_address_i,5,0);
  encoders_block_5_write_address_i <= pkg_extract(write_address_i,5,0);
  OUTENC_PROTOCOL_o_1 <= encoders_block_5_OUTENC_PROTOCOL_o;
  INENC_PROTOCOL_o_1 <= encoders_block_5_INENC_PROTOCOL_o;
  posn_o_1 <= encoders_block_5_posn_o;
  zz_OUTENC_read_strobe_i_2 <= pkg_toStdLogic(pkg_extract(read_address_i,9,6) = pkg_stdLogicVector("0010"));
  zz_OUTENC_write_strobe_i_2 <= pkg_toStdLogic(pkg_extract(write_address_i,9,6) = pkg_stdLogicVector("0010"));
  encoders_block_6_OUTENC_read_strobe_i <= (zz_OUTENC_read_strobe_i_2 and OUTENC_read_strobe_i);
  OUTENC_read_data_2 <= encoders_block_6_OUTENC_read_data_o;
  encoders_block_6_OUTENC_write_strobe_i <= (zz_OUTENC_write_strobe_i_2 and OUTENC_write_strobe_i);
  encoders_block_6_INENC_read_strobe_i <= (zz_OUTENC_read_strobe_i_2 and INENC_read_strobe_i);
  INENC_read_data_2 <= encoders_block_6_INENC_read_data_o;
  encoders_block_6_INENC_write_strobe_i <= (zz_OUTENC_write_strobe_i_2 and INENC_write_strobe_i);
  encoders_block_6_read_address_i <= pkg_extract(read_address_i,5,0);
  encoders_block_6_write_address_i <= pkg_extract(write_address_i,5,0);
  OUTENC_PROTOCOL_o_2 <= encoders_block_6_OUTENC_PROTOCOL_o;
  INENC_PROTOCOL_o_2 <= encoders_block_6_INENC_PROTOCOL_o;
  posn_o_2 <= encoders_block_6_posn_o;
  zz_OUTENC_read_strobe_i_3 <= pkg_toStdLogic(pkg_extract(read_address_i,9,6) = pkg_stdLogicVector("0011"));
  zz_OUTENC_write_strobe_i_3 <= pkg_toStdLogic(pkg_extract(write_address_i,9,6) = pkg_stdLogicVector("0011"));
  encoders_block_7_OUTENC_read_strobe_i <= (zz_OUTENC_read_strobe_i_3 and OUTENC_read_strobe_i);
  OUTENC_read_data_3 <= encoders_block_7_OUTENC_read_data_o;
  encoders_block_7_OUTENC_write_strobe_i <= (zz_OUTENC_write_strobe_i_3 and OUTENC_write_strobe_i);
  encoders_block_7_INENC_read_strobe_i <= (zz_OUTENC_read_strobe_i_3 and INENC_read_strobe_i);
  INENC_read_data_3 <= encoders_block_7_INENC_read_data_o;
  encoders_block_7_INENC_write_strobe_i <= (zz_OUTENC_write_strobe_i_3 and INENC_write_strobe_i);
  encoders_block_7_read_address_i <= pkg_extract(read_address_i,5,0);
  encoders_block_7_write_address_i <= pkg_extract(write_address_i,5,0);
  OUTENC_PROTOCOL_o_3 <= encoders_block_7_OUTENC_PROTOCOL_o;
  INENC_PROTOCOL_o_3 <= encoders_block_7_INENC_PROTOCOL_o;
  posn_o_3 <= encoders_block_7_posn_o;
end arch;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.top_defines.all;

entity encoders_top is
  port(
    reset_i : in std_logic;
    OUTENC_read_strobe_i : in std_logic;
    OUTENC_read_data_o : out std_logic_vector(31 downto 0);
    OUTENC_read_ack_o : out std_logic;
    OUTENC_write_strobe_i : in std_logic;
    OUTENC_write_ack_o : out std_logic;
    INENC_read_strobe_i : in std_logic;
    INENC_read_data_o : out std_logic_vector(31 downto 0);
    INENC_read_ack_o : out std_logic;
    INENC_write_strobe_i : in std_logic;
    INENC_write_ack_o : out std_logic;
    read_address_i : in std_logic_vector(9 downto 0);
    write_address_i : in std_logic_vector(9 downto 0);
    write_data_i : in std_logic_vector(31 downto 0);
    OUTENC_CONN_OUT_o : out std_logic_vector(3 downto 0);
    INENC_CONN_OUT_o : out std_logic_vector(3 downto 0);
    Am0_pad_io : inout std_logic_vector(3 downto 0);
    Bm0_pad_io : inout std_logic_vector(3 downto 0);
    Zm0_pad_io : inout std_logic_vector(3 downto 0);
    As0_pad_io : inout std_logic_vector(3 downto 0);
    Bs0_pad_io : inout std_logic_vector(3 downto 0);
    Zs0_pad_io : inout std_logic_vector(3 downto 0);
    clk_int_o : out std_logic_vector(3 downto 0);
    inenc_a_o : out std_logic_vector(3 downto 0);
    inenc_b_o : out std_logic_vector(3 downto 0);
    inenc_z_o : out std_logic_vector(3 downto 0);
    inenc_data_o : out std_logic_vector(3 downto 0);
    bit_bus_i : in std_logic_vector(127 downto 0);
    pos_bus_i : in pos_bus_t;
    DCARD_MODE_i : in std32_array(3 downto 0);
    posn_o : out std32_array(3 downto 0);
    OUTENC_PROTOCOL_o : out std32_array(3 downto 0);
    OUTENC_PROTOCOL_WSTB_o : out std_logic_vector(3 downto 0);
    INENC_PROTOCOL_o : out std32_array(3 downto 0);
    INENC_PROTOCOL_WSTB_o : out std_logic_vector(3 downto 0);
    clk_i : in std_logic
  );
end encoders_top;

architecture wrapper of encoders_top is
begin
  u_core : entity work.encoders_top_core
    port map(
      reset_i => reset_i,
      OUTENC_read_strobe_i => OUTENC_read_strobe_i,
      OUTENC_read_data_o => OUTENC_read_data_o,
      OUTENC_read_ack_o => OUTENC_read_ack_o,
      OUTENC_write_strobe_i => OUTENC_write_strobe_i,
      OUTENC_write_ack_o => OUTENC_write_ack_o,
      INENC_read_strobe_i => INENC_read_strobe_i,
      INENC_read_data_o => INENC_read_data_o,
      INENC_read_ack_o => INENC_read_ack_o,
      INENC_write_strobe_i => INENC_write_strobe_i,
      INENC_write_ack_o => INENC_write_ack_o,
      read_address_i => read_address_i,
      write_address_i => write_address_i,
      write_data_i => write_data_i,
      OUTENC_CONN_OUT_o => OUTENC_CONN_OUT_o,
      INENC_CONN_OUT_o => INENC_CONN_OUT_o,
      Am0_pad_io => Am0_pad_io,
      Bm0_pad_io => Bm0_pad_io,
      Zm0_pad_io => Zm0_pad_io,
      As0_pad_io => As0_pad_io,
      Bs0_pad_io => Bs0_pad_io,
      Zs0_pad_io => Zs0_pad_io,
      clk_int_o => clk_int_o,
      inenc_a_o => inenc_a_o,
      inenc_b_o => inenc_b_o,
      inenc_z_o => inenc_z_o,
      inenc_data_o => inenc_data_o,
      bit_bus_i => bit_bus_i,
      pos_bus_i_0 => pos_bus_i(0),
      pos_bus_i_1 => pos_bus_i(1),
      pos_bus_i_2 => pos_bus_i(2),
      pos_bus_i_3 => pos_bus_i(3),
      pos_bus_i_4 => pos_bus_i(4),
      pos_bus_i_5 => pos_bus_i(5),
      pos_bus_i_6 => pos_bus_i(6),
      pos_bus_i_7 => pos_bus_i(7),
      pos_bus_i_8 => pos_bus_i(8),
      pos_bus_i_9 => pos_bus_i(9),
      pos_bus_i_10 => pos_bus_i(10),
      pos_bus_i_11 => pos_bus_i(11),
      pos_bus_i_12 => pos_bus_i(12),
      pos_bus_i_13 => pos_bus_i(13),
      pos_bus_i_14 => pos_bus_i(14),
      pos_bus_i_15 => pos_bus_i(15),
      pos_bus_i_16 => pos_bus_i(16),
      pos_bus_i_17 => pos_bus_i(17),
      pos_bus_i_18 => pos_bus_i(18),
      pos_bus_i_19 => pos_bus_i(19),
      pos_bus_i_20 => pos_bus_i(20),
      pos_bus_i_21 => pos_bus_i(21),
      pos_bus_i_22 => pos_bus_i(22),
      pos_bus_i_23 => pos_bus_i(23),
      pos_bus_i_24 => pos_bus_i(24),
      pos_bus_i_25 => pos_bus_i(25),
      pos_bus_i_26 => pos_bus_i(26),
      pos_bus_i_27 => pos_bus_i(27),
      pos_bus_i_28 => pos_bus_i(28),
      pos_bus_i_29 => pos_bus_i(29),
      pos_bus_i_30 => pos_bus_i(30),
      pos_bus_i_31 => pos_bus_i(31),
      DCARD_MODE_i_0 => DCARD_MODE_i(0),
      DCARD_MODE_i_1 => DCARD_MODE_i(1),
      DCARD_MODE_i_2 => DCARD_MODE_i(2),
      DCARD_MODE_i_3 => DCARD_MODE_i(3),
      posn_o_0 => posn_o(0),
      posn_o_1 => posn_o(1),
      posn_o_2 => posn_o(2),
      posn_o_3 => posn_o(3),
      OUTENC_PROTOCOL_o_0 => OUTENC_PROTOCOL_o(0),
      OUTENC_PROTOCOL_o_1 => OUTENC_PROTOCOL_o(1),
      OUTENC_PROTOCOL_o_2 => OUTENC_PROTOCOL_o(2),
      OUTENC_PROTOCOL_o_3 => OUTENC_PROTOCOL_o(3),
      OUTENC_PROTOCOL_WSTB_o => OUTENC_PROTOCOL_WSTB_o,
      INENC_PROTOCOL_o_0 => INENC_PROTOCOL_o(0),
      INENC_PROTOCOL_o_1 => INENC_PROTOCOL_o(1),
      INENC_PROTOCOL_o_2 => INENC_PROTOCOL_o(2),
      INENC_PROTOCOL_o_3 => INENC_PROTOCOL_o(3),
      INENC_PROTOCOL_WSTB_o => INENC_PROTOCOL_WSTB_o,
      clk_i => clk_i
    );
end wrapper;
