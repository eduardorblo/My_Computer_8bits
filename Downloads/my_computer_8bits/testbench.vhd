library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity testbench is
end entity testbench;

architecture bench of testbench is
    
    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';

begin

    -- Gera clock
    clk_process : process
    begin
        while now < 500 ns loop
            clk <= '0'; wait for 5 ns;
            clk <= '1'; wait for 5 ns;
        end loop;
        wait;
    end process;

    -- DUT (top)
    DUT: entity work.myComputer_top
        port map(
            clk => clk,
            rst => rst
            
        );

    stimulus : process
    begin
        wait for 10 ns;
        rst <= '0';
        wait for 10 ns;
		

        assert false report "Fim da simulação." severity note;
        wait;
    end process;

end architecture bench;