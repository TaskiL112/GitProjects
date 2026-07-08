#! /bin/bash

#Variables

read -p "Please type number one: " num_one

read -p "Please type number two: " num_two

read -p "Please type the calculation you want: " calculation





#The short way to do it:

#result=$(($num_one $calculation $num_two))

#echo "The result = $result"







#The functions

Sum() {

        result=$(($num_one + $num_two))

}



Minas() {

        result=$(($num_one - $num_two))

}



Times() {

        result=$(($num_one * $num_two))

}



Division() {

        result=$(($num_one / $num_two))

}





#IF condition

if [[ $calculation == "+" ]]

then Sum

elif [[ $calculation == "-" ]]

then Minas

elif [[ $calculation == "*" ]]

then Times

elif [[ $calculation == "/" ]]

then Division

else echo "Please type (+, -, *, /)"

fi



#The output

echo "The result = $result"




