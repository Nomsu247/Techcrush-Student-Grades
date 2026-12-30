
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract TechcrushActors {

    address public techCrushORG;

    error wrongOrgCaller();
    error tutorAdded();
    error tutorRemoved();

    address[] public arr_tutors;
    mapping(address => bool) public m_tutors;

    constructor() {
        techCrushORG = msg.sender;
    }

    function addTutors(address _tutorAccount) public {
        if (msg.sender != techCrushORG) {
            revert wrongOrgCaller();
        }

        if (m_tutors[_tutorAccount]) {
            revert tutorAdded();
        }

        m_tutors[_tutorAccount] = true;
        arr_tutors.push(_tutorAccount);
    }

    function removeTutor(address _tutorAccount) public {
        if (msg.sender != techCrushORG) {
            revert wrongOrgCaller();
        }

        if (!m_tutors[_tutorAccount]) {
            revert tutorRemoved();
        }

        m_tutors[_tutorAccount] = false;
    }
}
