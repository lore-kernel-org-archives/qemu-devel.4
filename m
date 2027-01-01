Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FB1606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=doUUXx3I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvb-00019G-8E; Fri, 01 Jan 2027 14:04:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvK-0000ls-Bj
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:23 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhvI-0000DS-Fm
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:21 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0IHT438200; Fri, 1 Jan 2027 19:04:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=zbLkpXGLQm9dPaoC7
 2kJFtrBZEf2W2QRC+2PGfaC2qQ=; b=doUUXx3IMeFneLbKbDWdYHCD6vV+Ehb8I
 gnxq6cH2sT9i8HEiOoxwV84JJHdaMqsEsXn6y9xcFK345DYbmSowXEDPkUwLfdfT
 WIm4AR8znzcG7RHRwFuucDujyohzcYvfQHMQ1qk56iQqyM1Vq3fyO9PBp/+6ZZJc
 jcU6ImevdikWNhWzwMNSprQAKWX0DKccBYjxjGDVLy3ICamMO5k22HvI4ZBaMjtv
 Ut6mLvBgaHlw3tf9gNKM1kUwBtkb1VhcFRyXAY5OWWxW12nJjHoOvh1rjzQ1xIeB
 5JmTVLBF4x7I88ogHw3HUXxNW4pJ0/6KMBW7r5MzqW99f4Clb5geQ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30j5xgm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:19 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InOiF3568697; Fri, 1 Jan 2027 19:04:18 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7cjsph7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:04:18 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J4IuK31064740
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:04:18 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B39125803F;
 Fri,  1 Jan 2027 19:04:17 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E7CD358061;
 Fri,  1 Jan 2027 19:04:15 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:15 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PULL 09/18] spapr: nested: restore SPURR, not PURR, on nested load
Date: Sat,  2 Jan 2027 00:33:31 +0530
Message-ID: <20270101190322.26493-29-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX29OIPphNV+sd
 W8panrDKNlsRUxSdniHvLwNMGJN5Wi/Qey9Jrn8g4XR9pF6LipwULD84OfNwNvFVRDG5oruV4re
 O/RTJpYyqxGOQx8XPGkISTIhFDjUmw0=
X-Proofpoint-GUID: 4_PHLf-jR3n_DsoT9kmnc8wzGvLjrvNA
X-Proofpoint-ORIG-GUID: 4_PHLf-jR3n_DsoT9kmnc8wzGvLjrvNA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX/FPqEM3D3Wj0
 mZbunhDca9oNZhx7ismXUXmt/Xc3N547Fe7GzyMCQ/H8lHScirQbb+5e9EXloTAxuSJF/3uZsUS
 w5C1WJF6zzn1Paa3oFKh1WvYcyHWcf215sF3jKTicI4bZL2/afYuLnxgqn7CsIFfi8OyPPzQQyb
 Jn+Y+HNYIMCSdERCKwI0S2ymEqGxOUFt4gvpf4Bse1gRNAK04etGSvxDgt/CH5cxZqck0QAliWH
 qBSZzQA0wbOti21OsQ6hoPe/v3o+xJo6eQGsumnnGzdp1H3ZUDvxfQ2iaN40/zma9q1+w5JeeM2
 DMD1ppKOHN1xVzbWK4ukFeeKoZ3jlKO3/6tQtcmFhLiFzz52gckgL4tatElGo+l1mQlkVZljBwk
 LcokjRBSAt7ZiNeV9kTS9oPFaGy3IGiQc4fxhPBxhMZ6Atyb7UHAEGvclM3W92sgqOnoU6B0ZB7
 PMWMQfsUWgOZWZ8XUcw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b37f8b3 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=grAbOuVVY5ie-jmIS4MA:9
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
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

From: "Michael S. Tsirkin" <mst@redhat.com>

There's an obvious copy and paste typo in nested_load_state: it stores
the saved purr value into SPURR instead of the saved spurr value.

This was observed by the kvm-unit-tests sprs test, which
writes distinct PURR and SPURR values before entering a nested guest and
asserts each is preserved across the world switch: SPURR comes back
holding PURR's value.

To fix, load SPURR from the saved spurr field.  Now both registers
are preserved independently across nested entry and exit.

Fixes: bb23bccebc7f ("spapr: nested: Extend nested_ppc_state for nested PAPR API")
Cc: Harsh Prateek Bora <harshpb@linux.ibm.com>
AI-used-for: debug, code
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <2b5bcebaa21183197c1a28e6d89b946abc421996.1798046118.git.mst@redhat.com>
Reviewed-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/ppc/spapr_nested.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 10cf634da1..60688d703d 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -268,7 +268,7 @@ static void nested_load_state(PowerPCCPU *cpu, struct nested_ppc_state *load)
         env->spr[SPR_DAWRX0] = load->dawrx0;
         env->spr[SPR_CIABR] = load->ciabr;
         env->spr[SPR_PURR] = load->purr;
-        env->spr[SPR_SPURR] = load->purr;
+        env->spr[SPR_SPURR] = load->spurr;
         env->spr[SPR_IC] = load->ic;
         env->spr[SPR_VTB] = load->vtb;
         env->spr[SPR_HDAR] = load->hdar;
-- 
2.52.0


