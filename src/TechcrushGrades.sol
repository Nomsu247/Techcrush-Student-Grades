
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {TechcrushActors} from "./TechcrushActor.sol";

contract TechcrushGrades is TechcrushActors {

    error StudentCreatedAlready();
    error wrongTutor();
    error wrongScore();
    error StudentNotCreated();

    struct Student {
        string name;
        address student;
        uint256 score;
        bool hasPassed;
        bool studentCreated;
    }

    uint256 public gradingFunds;

    mapping(address => Student) private studentFiles;

    // Create a student account
    function createStudent(
        string memory _name,
        address _studentAccount
    ) public payable {

        if (studentFiles[_studentAccount].studentCreated) {
            revert StudentCreatedAlready();
        }

        studentFiles[_studentAccount] = Student({
            name: _name,
            student: _studentAccount,
            score: 0,
            hasPassed: false,
            studentCreated: true
        });

        gradingFunds += msg.value;
    }

    // Tutor records student scores
    function recordStudentScores(
        string memory _name,
        address _studentAccount,
        uint256 _score
    ) public {

        if (!m_tutors[msg.sender]) {
            revert wrongTutor();
        }

        if (!studentFiles[_studentAccount].studentCreated) {
            revert StudentNotCreated();
        }

        if (_score == 0 || _score > 100) {
            revert wrongScore();
        }

        studentFiles[_studentAccount] = Student({
            name: _name,
            student: _studentAccount,
            score: _score,
            hasPassed: _score > 65,
            studentCreated: true
        });
    }

    // Student views their own grade
    function viewGrade()
        public
        view
        returns (uint256 scores, bool hasPassed)
    {
        Student memory student = studentFiles[msg.sender];

        return (student.score, student.hasPassed);
    }

    // Additional function: student updates their name
    function updateMyName(string memory _newName) public {

        if (!studentFiles[msg.sender].studentCreated) {
            revert StudentNotCreated();
        }

        studentFiles[msg.sender].name = _newName;
    }

    // Addition function
    function doAdd(
        uint256 x,
        uint256 y
    ) public pure returns (uint256) {
        return x + y;
    }
}
