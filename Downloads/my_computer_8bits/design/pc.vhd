library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pc is
    port(
        clk      : in  std_logic;
        rst      : in  std_logic;
        PCNew    : in  std_logic_vector(7 downto 0);
        Address  : out std_logic_vector(7 downto 0)
    );
end entity pc;

architecture rtl of pc is
    signal pc_reg : std_logic_vector(7 downto 0) := (others => '0');
begin
    process(clk)
    begin 
        if rising_edge(clk) then
            if rst = '1' then
                pc_reg <= (others => '0');
            else
                pc_reg <= PCNew;
            end if;
        end if;
    end process;

    Address <= pc_reg;
end architecture rtl;
