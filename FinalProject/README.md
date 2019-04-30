# DESCRITPION

Team Nexus is tasked to create a TA hiring hub more info [here](http://web.cse.ohio-state.edu/~sharkey.30/3901/labs/project6.html "Final Project Info").

While our version on heroku is [here](https://secure-citadel-39480.herokuapp.com/).

# SET-UP
1.) Make sure you have the latest version of ruby 
> rbenv install 2.6.0
>

2.) install Postgres by running the following in the terminal.
>sudo apt-get install postgresql-10
>

3.) Change to the FinalProject directory and run in the terminal 
>bundle install
>

4.) Run
>bundle update
>

5.) Create the development DB by running the following in the terminal with name_of_user replaced with VM user name.
>sudo -u postgres createuser name_of_user

>sudo -u postgres createdb -O name_of_user FinalProject_development
>

6.) open up psql
>sudo -u postgres -i
>
>psql
>


7.) Grant additional permissions by running in the postgres CLI (replace name_of_user with name in step 5).
>ALTER USER name_of_user CREATEDB;
>

8.)Open up another terminal window to the FinalProject directory

9.)Run
>rails db:setup
>
>rails s
>

10.) Go to the specified port in a web browser (usually localhost:3000)

# LOG-IN INFORMATION

## login credential for admin
email: admin@admin.com

password: 123456

## login credential for professor
email: teacher@teacher.com

password: 123456


## login credential for student
email: student@student.com

password: 123456
