<<<<<<< HEAD
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity newspaper_vending is
    port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        nickel    : in  STD_LOGIC;
        dime      : in  STD_LOGIC;
        newspaper : out STD_LOGIC
    );
end newspaper_vending;

architecture RTL of newspaper_vending is

    type state_type is (S0, S5, S10, VEND);
    signal current_state : state_type;
    signal next_state    : state_type;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= S0;
        elsif rising_edge(clk) then
            current_state <= next_state;
        end if;
    end process;

    process(current_state, nickel, dime)
    begin
        next_state <= current_state;

        case current_state is

            when S0 =>
                if nickel = '1' then
                    next_state <= S5;
                elsif dime = '1' then
                    next_state <= S10;
                end if;

            when S5 =>
                if nickel = '1' then
                    next_state <= S10;
                elsif dime = '1' then
                    next_state <= VEND;
                end if;

            when S10 =>
                if nickel = '1' then
                    next_state <= VEND;
                elsif dime = '1' then
                    next_state <= S0;
                end if;

            when VEND =>
                next_state <= S0;

        end case;
    end process;

    newspaper <= '1' when current_state = VEND else '0';

=======
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity newspaper_vending is
    port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        nickel    : in  STD_LOGIC;
        dime      : in  STD_LOGIC;
        newspaper : out STD_LOGIC
    );
end newspaper_vending;

architecture RTL of newspaper_vending is

    type state_type is (S0, S5, S10, VEND);
    signal current_state : state_type;
    signal next_state    : state_type;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= S0;
        elsif rising_edge(clk) then
            current_state <= next_state;
        end if;
    end process;

    process(current_state, nickel, dime)
    begin
        next_state <= current_state;

        case current_state is

            when S0 =>
                if nickel = '1' then
                    next_state <= S5;
                elsif dime = '1' then
                    next_state <= S10;
                end if;

            when S5 =>
                if nickel = '1' then
                    next_state <= S10;
                elsif dime = '1' then
                    next_state <= VEND;
                end if;

            when S10 =>
                if nickel = '1' then
                    next_state <= VEND;
                elsif dime = '1' then
                    next_state <= S0;
                end if;

            when VEND =>
                next_state <= S0;

        end case;
    end process;

    newspaper <= '1' when current_state = VEND else '0';

>>>>>>> f084f73919323b3ad107c377e4296955a1fef999
end RTL;