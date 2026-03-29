library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Arty_Digilent_TopLevel is
    Port (
        CLK100MHZ : in STD_LOGIC;
        sw        : in STD_LOGIC_VECTOR(3 downto 0);
        btn       : in STD_LOGIC_VECTOR(3 downto 0);
        led       : out STD_LOGIC_VECTOR(3 downto 0);
        led0_r : out STD_LOGIC; led0_g : out STD_LOGIC; led0_b : out STD_LOGIC;                
        led1_r : out STD_LOGIC; led1_g : out STD_LOGIC; led1_b : out STD_LOGIC;
        led2_r : out STD_LOGIC; led2_g : out STD_LOGIC; led2_b : out STD_LOGIC;                
        led3_r : out STD_LOGIC; led3_g : out STD_LOGIC; led3_b : out STD_LOGIC
    );
end Arty_Digilent_TopLevel;

architecture Behavioral of Arty_Digilent_TopLevel is

    component Arty_Digilent_Div_Freq_1Hz
    Port (
        clk       : in std_logic;                           
        reset     : in std_logic;
        clk1Hz    : out std_logic                           
    );
    end component;

    -- Déclarer ci-dessous votre component Compt_Decomp_N_bits
    
    -- Fin de déclaration du component Compt_Decomp_N_bits

    
    -- déclaration des constantes et signaux internes 
    constant N : integer := 4;
    
    signal my_reset, my_cpt, my_clk_1Hz: std_logic;
    signal my_s1 : std_logic_vector (N-1 downto 0);

begin

    myArty_Digilent_Div_Freq_1Hz : Arty_Digilent_Div_Freq_1Hz
    port map (
        clk => CLK100MHz,                            
        reset => my_reset,
        clk1Hz => my_clk_1Hz                          
    );

    -- Instancier ci-dessous votre component Compt_Decomp_N_bits (penser aux generic map et port map)
    
    -- Fin d'instanciation du component Compt_Decomp_N_bits
    

    -- Connexions des signaux internes aux entrées et aux sorties

    -- Fin de connexion des signaux internes aux entrées et aux sorties


    -- Mise à 0 des leds de couleurs RGB
    led0_r <= '0'; led0_g <= '0'; led0_b <= '0';
    led1_r <= '0'; led1_g <= '0'; led1_b <= '0';
    led2_r <= '0'; led2_g <= '0'; led2_b <= '0';
    led3_r <= '0'; led3_g <= '0'; led3_b <= '0';
    
end Behavioral;
