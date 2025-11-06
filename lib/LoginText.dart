import 'package:flutter/material.dart';


class ipl extends StatelessWidget {
  Color? color;
  final Color ? fillcolor;
  String? textt;
  Text? text;
  Border? border;
  Icon ? preicon;
  Icon ? surffixIcon;
  TextEditingController? ctrl;
  FormFieldValidator<String?>? validator;
  void  Function()? tap;
  ValueChanged<String>? onch;
  Decoration? decoration;
  InputDecoration? inputDecoration;
  final bool filled;
  bool show = false;


  final bool onsec;

  String? emitxt;
  ipl({super.key,required this.show,this.filled=true,
    this.fillcolor=Colors.white,this.inputDecoration,this.decoration,this.tap,
    this.onch,this.emitxt,this.onsec = false,this.border,this.text,
    this.color,this.validator,this.ctrl,this.preicon,this.surffixIcon,
    this.textt});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tap,
      child: Visibility(
        visible: show,
        child: TextFormField(

          controller: ctrl,
          validator: validator,
          obscureText: onsec,

          onChanged: onch,
          style: TextStyle(color: color),

          decoration: InputDecoration(

            prefixIcon: preicon,
            suffixIcon: surffixIcon,
            hintText: textt,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(),

          ),
        ),
      ),
    );
  }
}
