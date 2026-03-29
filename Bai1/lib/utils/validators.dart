class Validators {
  static String? validateFullName(String? value){
    if(value == null || value.trim().isEmpty){
      return "Vui lòng nhập họ và tên!";
    }
    return null;
  }
  static String? validateEmail(String? value){
    if(value == null || value.trim().isEmpty){
      return "Vui lòng nhập Email!";
    }
    final emailRegex=RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if(!emailRegex.hasMatch(value)) {
      return "Email không hợp lệ!";
    }
    return null;
  }
  static String? validatePassword(String? value){
    if(value == null || value.trim().isEmpty){
      return "Vui lòng nhập mật khẩu!";
    }
    if(value.length<6){
      return "Mật khẩu phải tối thiểu 6 kí tự!";
    }
    return null;
  }

}