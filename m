Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D38606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cmGn+68S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6NL-0002iw-FW; Mon, 28 Dec 2026 03:46:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6NJ-0002hJ-7y; Mon, 28 Dec 2026 03:46:37 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6NH-0007ji-Jr; Mon, 28 Dec 2026 03:46:37 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS80emU373268; Mon, 28 Dec 2026 08:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=rDa1o6Q8ueAEISgGC
 j3enDmK0F45oB/HTilcRqVuOgk=; b=cmGn+68Smo5BoVfBhg0G8GHr9JAU+UmLt
 BfglEBm8DmA80qj2ve8P5a8Hmhj11RhsXF5Jw9j9bTiZF6Ek9pKrKmYhzvOXHPWQ
 o3boIDBnJ/kzZEgLn7R6fEKFziU8gGO/LC7wgiImAKAsbbPWhur0StVVV0qNl7ZC
 PspaV/+kFpd7pjrSh7kL8xxAS09kJubWOchFItjXqq4ZL6oMFca4fPp6KpXN+YFm
 xLRmNDAYhlamgOwk1wUj5mqTbSffodqCPRotyiPqZzFEN0ZIBbnlbkfa7C8sE/Vm
 uha4fYNt3yXewFp/JjmwpgRw9Jq3T3KM6/31G4XcHNHZXF5s+60tQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hp5x4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7nbKn400257; Mon, 28 Dec 2026 08:46:33 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w3yab-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS8kVfO24183356
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 08:46:31 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 788D15805C;
 Mon, 28 Dec 2026 08:46:31 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E12025805A;
 Mon, 28 Dec 2026 08:46:27 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 08:46:27 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v3 3/3] spapr: nested: Reject zero length buffer in
 H_GUEST_{GET, SET}_STATE
Date: Mon, 28 Dec 2026 14:15:48 +0530
Message-ID: <20261228084548.191523-4-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228084548.191523-1-uverma@linux.ibm.com>
References: <20261228084548.191523-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX8YPjK13nlQ/w
 nRLE2pmgENuPOWjX+z87+KM0lmQmNAORozypyY+uOTnjt8jkDzG6ub2yjPWJi7fJouyI4HmdAcY
 mMF0reTUycVu6h2lbOHgQdymDc7+6jA=
X-Proofpoint-GUID: 7s4z-j8uuJhGPFhCrW_r7Mq0Ud9yzHpr
X-Proofpoint-ORIG-GUID: BotZfuYXUtguwWrc2Cep-3kHCyrvb3Ie
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX/besToLQbY/w
 fR6ryLi8hqhZf7y00VqFxY0+UJdWuxmA/CrzDHSzoZ1L8uCYdZNVd1mssTtFOxwn5P0JJIS0X+z
 mVChKBpqceXiS/GdNYinHHkyT3wIxA3y19Vcv4f+dEXMKOvyi6NLg5Lt2BzqV7HCLUF74yobVnI
 8e0K1aTsA42DHU1JS9f4BSIJYWWGfplFg1IRhlTedlLUFyf/dAc3JpAfPO8Rs4OFDGuels2e8UY
 GN3vHLCmDX5qCtPKQ/D/XdyC6/QFLUGmfreXpbBFjsmR5hHNTNMJ08FkGhzOZNhMhA8xqUAqCzr
 vYh3w1yNQGJE63rzVtYDhJIfxkY317bIxGrf9KbZXTexbuf15BR2ZQYDykpyC2zhTzUc6luRv8g
 wuc7QMkbEfPohsWGzbIG5hG2bO/hOQz3U9l0XwnOrGVwfZ7jGyNd6bG4oNMWifrike6j+UPrfaB
 JgXV7/8m6JxRjaZmPUA==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b3221ea cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8
 a=WzvyLhdi9GayP7v4DUUA:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032
Received-SPF: pass client-ip=148.163.158.5; envelope-from=uverma@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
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
---
 hw/ppc/spapr_nested.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index 3ce2271ad6..ba2ba23b0d 100644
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
2.55.0


