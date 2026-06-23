import '/flutter_flow/flutter_flow_util.dart';
import '/stage2to_fix/componente2/button2/button2_widget.dart';
import '/stage2to_fix/componente2/text_field2/text_field2_widget.dart';
import 'editar_perfil_widget.dart' show EditarPerfilWidget;
import 'package:flutter/material.dart';

class EditarPerfilModel extends FlutterFlowModel<EditarPerfilWidget> {
  ///  Local state fields for this page.

  bool isPhotoLoading = false;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataPerfil = false;
  FFUploadedFile uploadedLocalFile_uploadDataPerfil =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataPerfil = '';

  // Model for Name.
  late TextField2Model nameModel;
  // Model for Phone.
  late TextField2Model phoneModel;
  // Model for Button.
  late Button2Model buttonModel;

  @override
  void initState(BuildContext context) {
    nameModel = createModel(context, () => TextField2Model());
    phoneModel = createModel(context, () => TextField2Model());
    buttonModel = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    nameModel.dispose();
    phoneModel.dispose();
    buttonModel.dispose();
  }
}
