library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control is
    port(
        instr       : in  std_logic_vector(7 downto 0);
        
        CtrlJump    : out std_logic; 
        CtrlAluSrc  : out std_logic; 
        CtrlAluOp   : out std_logic_vector(2 downto 0)
    );
end entity;

architecture DECODER of control is
begin
    process(instr)
    begin
       
        CtrlJump   <= '0';
        CtrlAluSrc <= '0';
        CtrlAluOp  <= "000";

       
        case instr(7 downto 5) is

            when "000" =>  -- ADD R*,R*
                CtrlAluSrc <= '0';        
                CtrlAluOp  <= "000";     
                CtrlJump   <= '0';

            when "001" =>  -- AND R*,R*
                CtrlAluSrc <= '0';
                CtrlAluOp  <= "001";     
                CtrlJump   <= '0';

            when "010" =>  -- SUB R*,R*
                CtrlAluSrc <= '0';
                CtrlAluOp  <= "010";    
                CtrlJump   <= '0';

            when "011" =>  -- OR R*,R*
                CtrlAluSrc <= '0';
                CtrlAluOp  <= "011";     
                CtrlJump   <= '0';

            when "100" =>  -- MUL R*,R*
                CtrlAluSrc <= '0';
                CtrlAluOp  <= "101";     
                CtrlJump   <= '0';

            when "101" =>  -- XOR R*,R*
                CtrlAluSrc <= '0';
                CtrlAluOp  <= "100";     
                CtrlJump   <= '0';

            when "110" =>  -- J 
                CtrlAluSrc <= '0';       
                CtrlAluOp  <= "000";     
                CtrlJump   <= '1';

            when "111" =>  -- ADDI 
                CtrlAluSrc <= '1';      
                CtrlAluOp  <= "000";    
                CtrlJump   <= '0';

            when others =>
    			null;

        end case;
    end process;
end architecture;
