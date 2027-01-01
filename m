Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F463606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QPvh7MZY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvf-0001Nz-VI; Fri, 01 Jan 2027 14:04:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvH-0000kL-Gl
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvF-0008A8-D0
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:18 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J1MXp3299684; Fri, 1 Jan 2027 19:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=8V7LSPE64S2eYLA5S
 XCrVDSN9HpBItCaPI75mgkSZko=; b=QPvh7MZYh8jOk/JmqEpjCFtvlnswC7Ecd
 GyO9HsqKDwWMJs9ViFU9nmF4zlvAW8/tH0j37whICcrI6Jd3iW+YWOZbSDw9OWBM
 DgeEsBoVEGmUa/ItFqBmwYWLnkW0Mqb4oIKbfzPmd1EeMvBuX/aQoxqUkK8iBnbm
 PwLMrTdU6PgBuziyZ8BfA1UDj24kZZW8MA4oRPvIaex7uFxOrKahOTzVGglVGKaq
 2tfDFlAjzB6TafKOrfQmKxcsyOF469YdjB2wHQJ1S75x9aEcbj2YCfSx0Yc2bpGJ
 OLdQ5gs3hbf/5j177D7puS/TgdnUyUXsGECSkddkvkUXmZzG0x9zg==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edpq2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:16 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InMUK3680050; Fri, 1 Jan 2027 19:04:15 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9sn4k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:15 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4Eg230409326
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:15 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E0D5758056;
 Fri,  1 Jan 2027 19:04:14 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 300B45803F;
 Fri,  1 Jan 2027 19:04:12 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:11 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Gautam Menghani <gautam@linux.ibm.com>
Subject: [PULL 08/18] hw/ppc/spapr: Remove obsolete code for the pseries-5.2
 machine
Date: Sat,  2 Jan 2027 00:33:30 +0530
Message-ID: <20270101190322.26493-28-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX1HQnvgPHUjEY
 Gn2/h544mYNn6p/4pgdyFS5S6+ALv/pZCIlKkmP3TNu3V/DFsz5iH/mTM2udOirZot7mZYasuaG
 Im+beGxFu3a+pCwHFy1s227Lz1UROXg=
X-Proofpoint-ORIG-GUID: t8s9GvoSzHSukeoypLP5OcKpiPWZTIT_
X-Proofpoint-GUID: t8s9GvoSzHSukeoypLP5OcKpiPWZTIT_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX1E0/tNMXRdvU
 ++GGUKlhgXxmZYABlVjp1wxSOJpzSs1z2yu/0iRlGyWlNfjFA6jGtJA7uxEtmISU1ChXkxCXPt7
 /e4vc8/QQt6PsmyLmgeD4giKUA0DrfD1gME5E8daiKlOICKEtpr0WJFzC/R37yfQ5MBBFNc5N73
 s9qJVRPojqLUhM74DVNYtkET4keDtGwZUVGgeAJ3HtiYGYdaFH89bjFhnr10ZkdEzZxjNFzM4yQ
 hRhn6yDYxdcrMQnIERgmfe/QHne2dnLL//eOJVl+TTvaBQGnsiGAmIUITVRHspNQF7o/gow8muQ
 3wSJPyAufkQ9b9232OIhO4N6RBhCTyn/N9wudRKmMHR4qjO6CWO29FbCLL8h/GHolygU+meXFS1
 x23ik8YQlTgFwy+msG3zzK0hbl1X98wEBLe9QiZXmrQUgRRU3WfVPKqC3mhpiunatFRl2XUoJS0
 VW72CI+NOM8n4olS3rQ==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37f8b0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=EAZw2oR0xSkLUxXIoEMA:9
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Huth <thuth@redhat.com>

The pseries-5.2 machine has already been disabled automatically
since it is older than 6 years. Let's remove this dead code now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Message-ID: <20261201075536.40736-4-thuth@redhat.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/ppc/spapr.c | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index b6bc86848d..68e7b43692 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -4985,17 +4985,6 @@ static void spapr_machine_6_0_class_options(MachineClass *mc)
 
 DEFINE_SPAPR_MACHINE(6, 0);
 
-/*
- * pseries-5.2
- */
-static void spapr_machine_5_2_class_options(MachineClass *mc)
-{
-    spapr_machine_6_0_class_options(mc);
-    compat_props_add(mc->compat_props, hw_compat_5_2, hw_compat_5_2_len);
-}
-
-DEFINE_SPAPR_MACHINE(5, 2);
-
 static void spapr_machine_register_types(void)
 {
     type_register_static(&spapr_machine_info);
-- 
2.52.0


