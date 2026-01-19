import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
enum StatusEnum { inProgress, open, answered,onHold,closed }
class StatusChip extends StatelessWidget {
  final StatusEnum? chipType;
  final String? chipText;
  const StatusChip({ super.key,  this.chipType,  this.chipText});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: _getChipColor(chipType ?? StatusEnum.open),  // Provide a default value

          borderRadius: BorderRadius.circular(5),
          border: Border.all(color:_getChipBorderColor(chipType ?? StatusEnum.open) )),
      padding: EdgeInsets.all(6),
      child: Text(
        _getText(chipType ?? StatusEnum.open),
        style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: _getChipTextColor(chipType ?? StatusEnum.open),
            fontSize: 10),
      ),
    );
  }
  _getText(StatusEnum chipType) {
    switch (chipType) {
      case StatusEnum.open:
        return 'Open';
      case StatusEnum.inProgress:
        return 'In Progress';
      case StatusEnum.answered:
        return 'Answered';
      case StatusEnum.onHold:
        return 'On Hold';
      case StatusEnum.closed:
        return 'Closed';
    }
  }
  Color _getChipTextColor(StatusEnum chipType) {
    switch (chipType) {
      case StatusEnum.open:
        return const Color(0xFFFA4B4B);
      case StatusEnum.inProgress:
        return const Color(0xFF11BF0E);
      case StatusEnum.answered:
        return const Color(0xFF0000ff);
      case StatusEnum.onHold:
        return const Color(0xff6d6161);
      case StatusEnum.closed:
        return const Color(0xFF03a9f4);
    }
  }

  Color _getChipColor(StatusEnum chipType) {
    switch (chipType) {
      case StatusEnum.open:
        return const Color(0xFFFFEDED);
      case StatusEnum.inProgress:
        return const Color(0xFFE7F9E7);
      case StatusEnum.answered:
        return const Color(0xFFC6CDEF);
      case StatusEnum.onHold:
        return const Color(0xffe5e0e0);
      case StatusEnum.closed:
        return const Color(0xFFBFE2EF);
    }
  }

  Color _getChipBorderColor(StatusEnum chipType) {
    switch (chipType) {
      case StatusEnum.open:
        return const Color(0x1AFA4B4B);
      case StatusEnum.inProgress:
        return const Color(0x1A11BF0E);
      case StatusEnum.answered:
        return const Color(0x59000DFF);
      case StatusEnum.onHold:
        return const Color(0x60493E3E);
      case StatusEnum.closed:
        return const Color(0x2C18AFDE);
    }
  }
}
