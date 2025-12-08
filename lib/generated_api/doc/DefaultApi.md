# exchange_rate_client.api.DefaultApi

## Load the API package
```dart
import 'package:exchange_rate_client/api.dart';
```

All URIs are relative to *https://v6.exchangerate-api.com/v6/37028323745a452c91ffc09a*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getCodes**](DefaultApi.md#getcodes) | **GET** /codes | Get currency codes
[**getLatestRates**](DefaultApi.md#getlatestrates) | **GET** /latest/{baseCurrency} | Get latest rates


# **getCodes**
> CodesResponse getCodes()

Get currency codes

### Example
```dart
import 'package:exchange_rate_client/api.dart';

final api_instance = DefaultApi();

try {
    final result = api_instance.getCodes();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->getCodes: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CodesResponse**](CodesResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLatestRates**
> RatesResponse getLatestRates(baseCurrency)

Get latest rates

### Example
```dart
import 'package:exchange_rate_client/api.dart';

final api_instance = DefaultApi();
final baseCurrency = baseCurrency_example; // String | 

try {
    final result = api_instance.getLatestRates(baseCurrency);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->getLatestRates: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **baseCurrency** | **String**|  | 

### Return type

[**RatesResponse**](RatesResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

