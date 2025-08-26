import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:random_quotes_api_flutter/controller/provderquote.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quote1 = Provider.of<quoteprovider>(context, listen: true);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.purple.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: quote1.isloding
              ? CircularProgressIndicator(color: Colors.white)
              : quote1.error != null
                  ? Text(
                      "Error: ${quote1.error}",
                      style: GoogleFonts.montserrat(
                        color: Colors.redAccent,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : quote1.fetchquote == null
                      ? Text(
                          "Press button to get a quote",
                          style: GoogleFonts.montserrat(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (quote1.fetchquote?.authorImage != null)
                                CircleAvatar(
                                  radius: 85,
                                  backgroundImage:
                                      NetworkImage(quote1.fetchquote!.authorImage!),
                                ),
                              SizedBox(height: 25),
                              Container(
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                      width: 1),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '"${quote1.fetchquote!.quote}"',
                                      style: GoogleFonts.lora(
                                        fontSize: 24,
                                        fontStyle: FontStyle.italic,
                                        color: Colors.white,
                                        height: 1.4,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 15),
                                    Text(
                                      "- ${quote1.fetchquote!.author}",
                                      style: GoogleFonts.montserrat(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.yellowAccent,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (quote1.hasPreviousQuote)
            FloatingActionButton(
              heroTag: "prev",
              backgroundColor: Colors.white,
              onPressed: () {
                quote1.showPreviousQuote();
              },
              child: Icon(Icons.arrow_back, color: Colors.deepPurple),
            ),
          SizedBox(width: 12),
          FloatingActionButton(
            heroTag: "next",
            backgroundColor: Colors.white,
            onPressed: () {
              quote1.Getquotee();
            },
            child: Icon(Icons.refresh, color: Colors.deepPurple),
          ),
        ],
      ),
    );
  }
}
