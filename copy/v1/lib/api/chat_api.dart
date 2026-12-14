import 'dart:convert';

import 'package:test2/constant/api_path.dart';
import 'package:test2/constant/constant.dart';
import 'package:test2/model/chat/dialog/check_dialog.dart';

import 'package:http/http.dart' as http;
import 'package:test2/model/chat/dialog/create_dialog.dart';
import 'package:test2/model/chat/messages/check_messages.dart';
import 'package:test2/model/chat/messages/read_messages.dart';
import 'package:test2/model/chat/messages/write_messages.dart';

class ChatApi {
  Future<CheckDialog> getDioalog(String access_token) async {
    final url = Uri.parse(
      '${Constant.SERVER_PATH}${ApiPath.API_MAIN}${ApiPath.CHAT_API}',
    );
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $access_token',
        },
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return CheckDialog.fromJson(responseData);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<CreateDialogResponse> createDialog(
    String access_token,
    CreateDialog dialog,
  ) async {
    final url = Uri.parse(
      '${Constant.SERVER_PATH}${ApiPath.API_MAIN}${ApiPath.CHAT_API}',
    );
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $access_token',
        },
        body: jsonEncode(dialog.toJson()),
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);
        return CreateDialogResponse.fromJson(responseData);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<CheckMessages> getMassage(
    String dialog_id,
    String access_token,
  ) async {
    final url = Uri.parse(
      '${Constant.SERVER_PATH}${ApiPath.API_MAIN}${ApiPath.CHAT_API}/${dialog_id}/${ApiPath.MESSAGES_API}',
    );
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $access_token',
        },
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);
        return CheckMessages.fromJson(responseData);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<WriteMessagesResponse> writeMessage(
    String dialog_id,
    String access_token,
    WriteMessages message,
  ) async {
    final url = Uri.parse(
      '${Constant.SERVER_PATH}${ApiPath.API_MAIN}${ApiPath.CHAT_API}/${dialog_id}/${ApiPath.MESSAGES_API}',
    );
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $access_token',
        },
        body: jsonEncode(message.toJson()),
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);
        return WriteMessagesResponse.fromJson(responseData);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> checkReadMessage(String dialog_id, String access_token, ReadMessages messageId) async {
    final url = Uri.parse(
      '${Constant.SERVER_PATH}${ApiPath.API_MAIN}${ApiPath.CHAT_API}/${dialog_id}/read',
    );
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $access_token',
        },
        body: jsonEncode(messageId.toJson())
      );
      if (response.statusCode != 200) {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> deleteDialog(String dialog_id, String access_token) async {
    final url = Uri.parse(
      '${Constant.SERVER_PATH}${ApiPath.API_MAIN}${ApiPath.CHAT_API}/${dialog_id}',
    );
    try {
      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $access_token',
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
