class StudentsController < ApplicationController
    def index
        @students = Student.all # will fetch all the students from the database and store them in the @students instance variable, which can be accessed in the corresponding view.
    end
    def new
        @student = Student.new
    end

  def create
    @student =Student.new(
        # first_name: params[:student][:first_name],
        # last_name: params[:student][:last_name],
        # email: params[:student][:email]

    )
     if @student.save
        redirect_to students_path, notice: "Student created successfully."
        else
        render :new
    end
end
# the above method is not the standard method. standard method is to use strong parameters and pass it to an action

    def show 
        @student = Student.find(params[:id])
    end
    def edit
        @student = Student.find(params[:id])
    end 
    def update
     @student = Student.find(params[:id])
     if @student.update(student_params)
        redirect_to students_path
     else 
        render :edit # added the update feature here 

     end  
    end
    def destroy
        @student = Student.find(params[:id])
        @student.destroy
        redirect_to student_path
    end

    private 
        def student_params
            params.require(:student).permit(:first_name, :last_name, :email)
        end

end
