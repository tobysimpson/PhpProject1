<?php

require_once "cls_db.php";
require_once "cls_xml.php";

//method
$mth = filter_input(INPUT_GET, "mth", FILTER_SANITIZE_STRING);

//call
$func = "des_" . $mth;
$func();

function des_prm() {
    $db = new cls_db();
    $db->conn->multi_query("SELECT * FROM vw_des_prm;");
    $dom = cls_xml::mul2dom($db->conn, "des/des_prm.xsl");
    header('Content-Type: text/xml');
    echo $dom->saveXML();
}

function des_cal1() {
    $db = new cls_db();
    $db->conn->multi_query("SELECT * FROM vw_des_cal1;");
    $dom = cls_xml::mul2dom($db->conn, "des/des_cal1.xsl");
    header('Content-Type: text/xml');
    echo $dom->saveXML();
}

function des_cal2() {
    $db = new cls_db();
    $db->conn->multi_query("SELECT * FROM vw_des_cal2;");
    $dom = cls_xml::mul2dom($db->conn, "des/des_cal2.xsl");
    header('Content-Type: text/xml');
    echo $dom->saveXML();
}

function des_cal3() {
    $db = new cls_db();
    $db->conn->multi_query("SELECT * FROM vw_des_cal3;");
    $dom = cls_xml::mul2dom($db->conn, "des/des_cal3.xsl");
    header('Content-Type: text/xml');
    echo $dom->saveXML();
}

function des_upd() {
    $db = new cls_db();
    $db->conn->multi_query("CALL sp_des_upd();");
    header("Location: https://toby.euler.usi.ch/upl.php?mth=hst");
}