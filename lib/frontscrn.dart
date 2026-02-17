import 'package:flutter/material.dart';
import 'package:investers/LOG.dart';
import 'package:investers/enterpreviours%20app/home.dart';
import 'package:investers/enterpreviours%20app/registerenterprivious.DART' hide LoginAll;
import 'package:investers/investorsREG.dart';
import 'package:investers/requst.dart';

class FRSCScreen extends StatefulWidget {
  const FRSCScreen({super.key});

  @override
  State<FRSCScreen> createState() => _FRSCScreenState();
}

class _FRSCScreenState extends State<FRSCScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
             
                Icon(
                  Icons.security,
                  size: 80,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(height: 20),
                
                // App Title
                Text(
                  'FRSC Portal',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                
  
                Text(
                  'Welcome to FRSC Services',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 40),
   
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      _navigateToLogin(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 2,
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                
                // Register Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () {
                      _navigateToRegister(context);
                    },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: BorderSide(
                        color: Theme.of(context).primaryColor,
                        width: 2,
                      ),
                    ),
                    child: Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Invs()));}, child: Text('admin only',style: TextStyle(color: Colors.blue),)),
                SizedBox(height: 5,),
                TextButton(
                  onPressed: () {
                    _showHelpDialog(context);
                  },
                  child: Text(
                    'Need Help?',
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToLogin(BuildContext context) {
    // Navigate to login screen
    Navigator.push(context, MaterialPageRoute(builder: (_) => LoginAll()));
    
    // For now, show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Navigating to Login Screen'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _navigateToRegister(BuildContext context) {
    // Navigate to register screen
    Navigator.push(context, MaterialPageRoute(builder: (_) => REG()));
    
    // For now, show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Navigating to Registration Screen'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Help & Support'),
        content: const Text(
          'For assistance with FRSC services, please contact:\n\n'
          'Phone: 0700-225-5372\n'
          'Email: help@frsc.gov.ng\n\n'
          'Or visit any FRSC office near you.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}