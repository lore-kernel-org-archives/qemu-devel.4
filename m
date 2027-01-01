Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17586606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jAChnjjJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhwC-0001mq-4F; Fri, 01 Jan 2027 14:05:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvc-0001Ga-JR; Fri, 01 Jan 2027 14:04:40 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhva-0002eW-P6; Fri, 01 Jan 2027 14:04:40 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0Mu8537061; Fri, 1 Jan 2027 19:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=vp2ErwUbjdK+8qmZZ
 X2EcFsms5YidOIN9MezNOmAZT4=; b=jAChnjjJzZBR54tK7drUFzpCOiT+C/uz9
 R9tTr9gxnzKpikiurpG/YHF9cLCLp8TWGaQEXJXlfl+9erU2mRmc34pccIYtATUg
 JgB5jSiFejMkYvKqblbpXzV+B10fHXIr4xN4+yJfcFbAsrWmGlrCY1L0zgTF6tiM
 Y5KZtUjczFgwc2rtfj1nSPuFn4jyQtgdOz3AMPuM7CKBHc4bAau/u/0cB4l7iE4L
 Q9OhWTGjNqn8t6Jf/PXhRpMbFZtzBm64Z89gJt/elWxQ6WuOYww9H417C654+gqL
 Z1VT3rQM47B9ZKWajCwPrWPZAN4OLmj1Dbwue8TUjERtAZxcytFzw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt53461j8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701Incxb3569097; Fri, 1 Jan 2027 19:04:36 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7cjspjb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4Y2t38732174
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:35 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD1CD5803F;
 Fri,  1 Jan 2027 19:04:34 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 37CBE5805A;
 Fri,  1 Jan 2027 19:04:31 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:30 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-stable@nongnu.org,
 Gautam Menghani <gautam@linux.ibm.com>,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PULL 13/18] spapr: nested: Reject zero length buffer in H_GUEST_{GET,
 SET}_STATE
Date: Sat,  2 Jan 2027 00:33:35 +0530
Message-ID: <20270101190322.26493-33-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX2ISDOhDeUq24
 BX3emtg/SYwQKEaBb+N7bxN5aWUmJ6BFwGpgymox4+28v7fyGypFBwpguOrJwOWvqNx6xZsBCT2
 ERTEkx8vCkfdXxabWae5Oo056lw4c0WzoazB4vpexSwNDkCDefbsDce8xtiGCWtU7FfnN/fTwEM
 PG8Ije0O8UoLMat+8RYmpKY9e0VonwCOyV9AWpSE3UNNTSngqceJglx904VWblc8Eet5mKU0gtP
 IzXWLmwrj0CvIHuhqqBvUEK6RQMIN//TC58hA/6SDb16Uq5CLMG7SabtC4jriBssWv66y+wBli/
 psraxq/SC3yzTUf7l+yqznmYLIUNX/ZiD3M8dQmNdSLiQMpD9v4XcKPZtcq6QE60kN2JVBj1Lm8
 WAKM1sVY7jhvZQyOqPeauDTjWSmoDx2yslYyMjwyWhtIVM70HH4bh382UYZJzk71zVTduFlF/2n
 cQZz477nUQeiUNwBleg==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37f8c4 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8 a=WzvyLhdi9GayP7v4DUUA:9
 a=Fg1AiH1G6rFz08G2ETeA:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 3n1aK1O5CClz7QBc_8MwjtPrw7pMffia
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX6vfv4FVCS0qw
 Bvfo4yzo5LkThyNn/oVEjhcqx05zpSry0Ftu3ZT428qAQT7Z4zVHl3dgAYjg4gIu5mX00+leNOs
 UGOb8CKesinGEsRqjynD5zsQU7dRZhI=
X-Proofpoint-ORIG-GUID: 3n1aK1O5CClz7QBc_8MwjtPrw7pMffia
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

From: Amit Machhiwal <amachhiw@linux.ibm.com>

PAPR requires H_GUEST_GET_STATE and H_GUEST_SET_STATE to return H_P5
when dataBufferSizeInBytes is 0.  QEMU does not check for it, and
address_space_map() returns NULL for a zero length.
map_and_getset_state() then jumps to out1 and calls
address_space_unmap() on the NULL pointer, so an L1 guest that passes
buflen = 0 crashes QEMU:

  Program received signal SIGSEGV, Segmentation fault.
  #0 address_space_unmap (buffer=0x0, len=0, ...) at system/physmem.c:3847
  #1 map_and_getset_state (...) at hw/ppc/spapr_nested.c:1536
  #2 h_guest_getset_state (...) at hw/ppc/spapr_nested.c:1592

Return H_P5 for a zero length together with the existing upper bound
check.  Also return directly when address_space_map() fails for any
other reason, as there is nothing to unmap.

Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
Cc: qemu-stable@nongnu.org
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
Message-ID: <20261228084548.191523-4-uverma@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/ppc/spapr_nested.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 3f25021ee1..9feb18ab5b 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -1538,7 +1538,7 @@ static target_ulong map_and_getset_state(PowerPCCPU *cpu,
         } else {
             rc = H_P4;
         }
-        goto out1;
+        return rc;
     }
 
     if (len != gsr->len) {
@@ -1567,7 +1567,7 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
     SpaprMachineStateNestedGuest *guest = NULL;
 
     gsr.buf = buf;
-    if (buflen > GSB_MAX_BUF_SIZE) {
+    if (buflen == 0 || buflen > GSB_MAX_BUF_SIZE) {
         return H_P5;
     }
     gsr.len = buflen;
-- 
2.52.0


