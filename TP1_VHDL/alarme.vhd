library IEEE;
use IEEE.std_logic_1164.all;

entity alarme is
    port (
        P1    : in  std_logic; 
        P2    : in  std_logic;  
        F1    : in  std_logic;  
        F2    : in  std_logic;  
        F3    : in  std_logic; 
        F4    : in  std_logic; 
        F5    : in  std_logic;  
        night : in  std_logic;  
        alarm : out std_logic   
    );
end alarme;

architecture alarmearch of alarme is

begin

    alarm <= night and ((not P1) or (not P2) or (not F1) or (not F2) or (not F3) or (not F4) or (not F5));

end alarmearch;