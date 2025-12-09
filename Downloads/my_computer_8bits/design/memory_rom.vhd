library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use ieee.std_logic_textio.all;

entity memory_rom is
  generic( 
    DATA_WIDTH      : integer := 8;
    ADDRESS_WIDTH   : integer := 8;
    DEPTH           : integer := 256
  );
  port (
    Address  : in std_logic_vector(ADDRESS_WIDTH-1 downto 0);
    instr    : out std_logic_vector(DATA_WIDTH-1 downto 0)
  );
end entity;

architecture behavior of memory_rom is

  type memory_type is array (0 to DEPTH-1) of std_logic_vector(DATA_WIDTH-1 downto 0);

  signal mem : memory_type := (others => (others => '0'));

 
  signal mem_loaded : std_logic := '0';

  function has_meta(s: std_logic_vector) return boolean is
  begin
    for i in s'range loop
      if s(i) /= '0' and s(i) /= '1' then
        return true;
      end if;
    end loop;
    return false;
  end function;

begin

 
  StartMemory: process
    use std.textio.all;
    file f: text open read_mode is "example1.bin";
    variable l: line;
    variable value: std_logic_vector(DATA_WIDTH-1 downto 0);
    variable i: integer := 0;
  begin
   
    while not endfile(f) loop
      readline(f, l);
      read(l, value);        
      mem(i) <= value;
      i := i + 1;
      if i = DEPTH then
        exit;
      end if;
    end loop;
    report "Memory load complete. Loaded " & integer'image(i) & " words." severity note;

    
    mem_loaded <= '1';

    wait; 
  end process StartMemory;

 
  process(Address, mem_loaded)
    variable idx : integer := 0;
  begin
    if mem_loaded = '0' then
     
      instr <= (others => '0');
    else
     
      if has_meta(Address) then
        report "memory_rom: Address contains meta-value at time " & time'image(now)
               & " Address = " & to_hstring(Address) severity warning;
        idx := 0; 
      else
        idx := to_integer(unsigned(Address));
        if idx < 0 or idx > DEPTH-1 then
          report "memory_rom: Address out of range: " & integer'image(idx) severity error;
          idx := 0;
        end if;
      end if;
      instr <= mem(idx);
    end if;
  end process;

end architecture behavior;
