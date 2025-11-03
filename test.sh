#!/bin/bash

main_function (){
        search_syslogs(){
        echo -e "\t\n  Enter Search Terms. Capitilzation does not matter, however, spacing does:\n\n\tBy default this will search all files in the Syslog directory and will count all instances of searched term"
        read input
        echo -e "\t\n Do you wish to limit the amount of ouput lines? (y/n)\nIf search term is to broad this may crash your terminal"
        read answer
            if [ $answer == "y" ];then
                echo -e "\t\n Enter the number of lines you wish to output: "
                read limit
                zgrep -ic "$input" var/log/syslog/*
                zgrep -im $limit "$input" var/log/syslog/*   
            fi    
            if [ $answer == "n" ];then
                echo -e "\n\t Count: "
                zgrep -ic "$input" var/log/syslog/*
                echo -e "\n\t Line Output: "
                zgrep -i "$input" var/log/syslog/*  
            fi


    }


    echo -e "\t\nWelcome to Infotainment Tools\n"

    PS3="Please choose an option: "
    select option in Search_Syslogs Search_Klogs Search_KernelPanics Search_Crashlogs Quit
        do
            case $option in
                Search_Syslogs)
                    search_syslogs;;
                Search_Klogs)
                    echo -e "\t\nSearching Klogs";;
                Search_KernelPanics)
                    echo -e "\t\nSearching Kernel Panics";;
                Search_Crashlogs)
                    echo -e "\t\nSearching Crashlogs";;
                quit)
                    break;;
            esac
        done

}

main_function