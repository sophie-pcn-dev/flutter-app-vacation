import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/activity_model.dart';
import '../../../providers/city_provider.dart';

class ActivityForm extends StatefulWidget {
  final String cityName;

  const ActivityForm({super.key, required this.cityName});

  @override
  // ignore: library_private_types_in_public_api
  _ActivityFormState createState() => _ActivityFormState();
}

class _ActivityFormState extends State<ActivityForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late FocusNode _priceFocusNode;
  late FocusNode _urlFocusNode;
  late Activity _newActivity;

  bool _isLoading = false;

  FormState get form {
    return _formKey.currentState!;
  }

  @override
  void initState() {
    _newActivity = Activity(
      city: widget.cityName,
      name: "",
      price: 0,
      image: "",
      status: ActivityStatus.ongoing,
    );
    _priceFocusNode = FocusNode();
    _urlFocusNode = FocusNode();
    super.initState();
  }

  Future<void> submitForm() async {
    try {
      if (form.validate()) {
        _formKey.currentState!.save();
        setState(() => _isLoading = true);
        await Provider.of<CityProvider>(
          context,
          listen: false,
        ).addActivityToCity(_newActivity);
        setState(() => _isLoading = false);
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      // ignore: avoid_print
      print('error');
    }
  }

  @override
  void dispose() {
    _priceFocusNode.dispose();
    _urlFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      child: Form(
        key: _formKey,
        child: Column(
          children: <Widget>[
            TextFormField(
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Nom',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Remplissez le nom';
                  // else if (_nameInputAsync != null) return _nameInputAsync;
                }
                return null;
              },
              onSaved: (value) => _newActivity.name = value!,
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_priceFocusNode),
              textInputAction: TextInputAction.next,
            ),
            SizedBox(
              height: 10,
            ),
            TextFormField(
              keyboardType: TextInputType.number,
              focusNode: _priceFocusNode,
              decoration: InputDecoration(
                hintText: 'Prix',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Remplissez le prix';
                }
                return null;
              },
              onSaved: (value) => _newActivity.price = double.parse(value!),
              onFieldSubmitted: (_) =>
                  FocusScope.of(context).requestFocus(_urlFocusNode),
              textInputAction: TextInputAction.next,
            ),
            SizedBox(
              height: 10,
            ),
            TextFormField(
              keyboardType: TextInputType.url,
              focusNode: _urlFocusNode,
              decoration: InputDecoration(
                hintText: 'Url image',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Remplissez l'Url";
                }
                return null;
              },
              onSaved: (value) => _newActivity.image = value!,
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                TextButton(
                  child: Text('annuler'),
                  onPressed: () => Navigator.pop(context),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : submitForm,
                  child: Text('sauvegarder'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}