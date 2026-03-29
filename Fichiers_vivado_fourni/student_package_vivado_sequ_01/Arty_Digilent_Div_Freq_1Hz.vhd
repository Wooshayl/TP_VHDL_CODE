library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Arty_Digilent_Div_Freq_1Hz is
    Port (
        clk       : in std_logic;                           -- Horloge à 100 MHz
        reset     : in std_logic;
        clk1Hz    : out std_logic                           -- Horloge à 1 Hz
    );
end Arty_Digilent_Div_Freq_1Hz;

architecture Behavioral of Arty_Digilent_Div_Freq_1Hz is

    -- Constantes de temps pour 100 MHz
    constant COUNT_1HZ : unsigned(27 downto 0) := to_unsigned(99_999_999, 28);  -- 1s
    
    signal counter    : unsigned(27 downto 0) := (others => '0');
    signal max_count  : unsigned(27 downto 0) := (others => '0');

begin

    process(clk, reset)
    begin
        if reset = '1' then
            counter  <= (others => '0');
            clk1Hz <= '0';
        elsif rising_edge(clk) then
            if counter >= COUNT_1HZ then
                counter  <= (others => '0');
                clk1Hz <= '1';
            else
                counter  <= counter + 1;
                clk1Hz <= '0';
            end if;
        end if;
    end process;

end Behavioral;
