import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/Features/upload/provider/UploadProvider.dart';
import 'package:upload_rapid/Features/upload/provider/Seo_Provider.dart';
import 'package:upload_rapid/Features/upload/widget/Getion_tags.dart';
import 'package:upload_rapid/Features/upload/widget/TextFormField_deskripsyon.dart';
import 'package:upload_rapid/Features/upload/widget/TextFormField_title.dart';
import 'package:upload_rapid/Features/upload/widget/auto_genere_seo_button.dart';
import 'package:upload_rapid/Features/upload/widget/continue-button.dart';
import 'package:upload_rapid/Features/upload/widget/annile_button.dart';

class SEODialog extends StatefulWidget {
  const SEODialog({super.key});

  @override
  State createState() {
    return _SEODialogState();
  }
}

class _SEODialogState extends State<SEODialog> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  List<String> _tags = [];

  @override
  Widget build(BuildContext context) {
    final seoProvider = context.watch<SeoProvider>();
    final listTags = seoProvider.tags;

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          bottomLeft: Radius.circular(15),
        ),
      ),
      contentPadding: EdgeInsets.zero,
      // Sèvi ak ConstrainedBox pou defini yon limit wotè maksimòm
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight:
              MediaQuery.of(context).size.height *
              0.9, // Pran max 90% wotè ekran an
          maxWidth: 800,
          minWidth: MediaQuery.of(context).size.width <= 600
              ? MediaQuery.of(context).size.width * 0.9
              : 800,
        ),
        // 1. SingleChildScrollView la se SOLISYON an pou "Overflow" la
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize
                  .min, // Enpòtan: Column nan pran sèlman espas li bezwen
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "SEODialog",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Divider(),

                Row(
                  mainAxisSize:
                      MainAxisSize.min, // Li pran sèlman plas bouton an
                  children: [
                    AutoGenereSeoButton(
                      Seo_genered: (title, description, tags) {
                        context.read<SeoProvider>().updateTags(tags);
                        setState(() {
                          _titleController.text = title;
                          _descriptionController.text = description;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(
                  height: 20,
                ), // Mete tout kontni ou yo isit la (Tit, Tags, Deskripsyon)
                Text(
                  'tit',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                MyTitleWidget(controller: _titleController),
                const SizedBox(height: 20),

                Text(
                  'deskripsyon',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 10),
                MyDeskripsyonWidget(controller: _descriptionController),
                const SizedBox(height: 20),

                Text(
                  'tags',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                // Nan build SEODialog la:
                TagsGestion(
                  // VALE KEY LA SE KLE A: depi string la chanje, widget la ap reset
                  key: ValueKey(_tags.join(',')),
                  initialTags: listTags,
                  onTagsChanged: (newTags) {
                    seoProvider.updateTags(
                      newTags,
                    ); //   // Si ou vle mete ajou provider a tou lè moun nan efase yon tag
                  },
                ),

                // ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AnnileButton(),
                    ContinueButton(
                      formKey: _formKey,
                      Cotinnue: () {
                        context.read<UploadProvider>().setSeo(
                          _titleController.text.trim(),
                          _descriptionController.text.trim(),
                          _tags,
                        );
                        context.pop(context);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
