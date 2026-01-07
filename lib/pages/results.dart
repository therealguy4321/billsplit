import 'package:flutter/material.dart';

class ResultsPage extends StatefulWidget {
  final String billAmount;
  final String taxPercentage;
  final double friends;
  final double tipAmount;

  const ResultsPage({
    super.key,
    required this.billAmount,
    required this.friends,
    required this.tipAmount,
    required this.taxPercentage,
  });

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  String dividedAmount = '0.00';

  @override
  void initState() {
    super.initState();
    calculateAmount();
  }

  void calculateAmount() {
    try {
      double bill = double.tryParse(widget.billAmount) ?? 0.0;
      double taxPercent = double.tryParse(widget.taxPercentage) ?? 0.0;

      double taxAmount = (bill * taxPercent) / 100;
      double totalAmount = bill + taxAmount + widget.tipAmount;
      double perPerson = totalAmount / widget.friends;

      setState(() {
        dividedAmount = perPerson.toStringAsFixed(2);
      });
    } catch (e) {
      print('Error: $e');
      setState(() {
        dividedAmount = '0.00';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double bill = double.tryParse(widget.billAmount) ?? 0.0;
    double taxPercent = double.tryParse(widget.taxPercentage) ?? 0.0;
    double taxAmount = (bill * taxPercent) / 100;
    double totalAmount = bill + taxAmount + widget.tipAmount;

    return Scaffold(
      appBar: AppBar(title: Text('Bill Split Results')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text('Each Person Pays:', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 10),
                      Text(
                        '\$$dividedAmount',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bill Details',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Original Bill:'),
                          Text('\$${bill.toStringAsFixed(2)}'),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Tax (${widget.taxPercentage}%):'),
                          Text('\$${taxAmount.toStringAsFixed(2)}'),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Tip Amount:'),
                          Text('\$${widget.tipAmount.toStringAsFixed(2)}'),
                        ],
                      ),
                      Divider(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Amount:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\$${totalAmount.toStringAsFixed(2)}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Split Between:'),
                          Text('${widget.friends.round()} people'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text('Calculate Another Bill'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
