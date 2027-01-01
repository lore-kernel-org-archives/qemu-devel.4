Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C420606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AKshy99y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvL-0000ln-Gl; Fri, 01 Jan 2027 14:04:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhuy-0000eQ-69
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:04:00 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhuw-0005EB-6X
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:59 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0HOj438180; Fri, 1 Jan 2027 19:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=U8tRJi
 4F9DUf3JNMfYaquntz4HReImDeIU6kxii94o4=; b=AKshy99yPGtcKsjyFFx4yA
 EH7d8VRlCZEcYdGCHpleZPHyjQnAfRxt6sMTBDKNQA0ThVbf2YESWGDn3EZXkxXT
 9NN2KdUP/hzHnX5pqskmisoS1utCOq+1JPvFzVtINAjyIcnPnmN5OMRLLCUS6oyp
 SiexotnaVdhLQ51opUnzAjEQl5WQf7uDQ322qS2od5Wo6rhxUXgW5mVQMkTzliJM
 JapwVUBlPYwPTg+C3Jhzk+8UJ+BUIlz8r8N4AYxRLQTy1abqyQNvZeE63JvCJi4K
 1vaU0OtCH47SF7tt+f9KiD8TifeT8eLJKmfzAQTuVcbVbYWeSMw30tavM1qv4mHQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30j5xf7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:03:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InPio3680060; Fri, 1 Jan 2027 19:03:56 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9sn3k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:03:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J3t5E59244878
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:03:55 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 84E4A58061;
 Fri,  1 Jan 2027 19:03:55 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CED2B5805A;
 Fri,  1 Jan 2027 19:03:52 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:03:52 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Narayana Murty N <nnmlinux@linux.ibm.com>
Subject: [PULL 03/18] hw/pci-host/pnv: Reject an invalid PHB version
Date: Sat,  2 Jan 2027 00:33:25 +0530
Message-ID: <20270101190322.26493-23-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXx9NhweBkUJ3w
 hiDmevEwPb62O8THbd0P3MHwObQSr2JpK06okBZpteKgRUwDvrIvQmSC+jGrCPcL+qaGgqGjBfS
 J91SNycr0Jh7rI+XvNDystq+nyFnuO0=
X-Proofpoint-GUID: Zwb98SiIe_toqGhWNgxwv6qsCSzpsMw-
X-Proofpoint-ORIG-GUID: Zwb98SiIe_toqGhWNgxwv6qsCSzpsMw-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX+25feS7mcew5
 7XrzOEtkw86DAMhA3Jwrr+7tfZX/gd9yJxQXex9OPdIV7k21tGiIMvXU5qPqLyEDVIJjaUdj6dP
 DGCTSQlJB82qxCPrwTDAMudNJWBz0Enn20jg+xRqetottMXJ7YKTD/PsHTaa4viHcYG3r6GV6xQ
 Ops+RU4oL6j4TndYx0fVeNre1wbIz9+ZeKBdpyXp7GjuBZbCfyluHzoZ8kzJD2HYrjTntfn6E1s
 SoPCOf8l6YHjwFnRbBsi8q+a8xM63+n3r8GtBMHHee0ye51V3XdG2wzQi1qmaxs2EAIxOTMt8Bu
 aqAlaYJ4Tk3lgHcfEcmpRCUmWNbCr5QSst/xveiXubFHkjYdDtqj0Hfbc3TWzXYEBioC3+dwWxT
 eLHINJvzuJiVdq9nGa1sGGTyslobb/O/9++P4Ia7iE54fs35Pt5pc369/P9ZTbZ9h9TKY0nSyIO
 rRU/lKv2Db4xe1Uj6eg==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b37f89d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=EUspDBNiAAAA:8 a=VnNF1IyMAAAA:8 a=CnagXfvYnoF3wH0sSkIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

pnv_phb_realize() only knows the PHB3, PHB4 and PHB5 versions
and hits g_assert_not_reached() for any other non-zero value.
Report an error instead.

Before:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
  ERROR:../hw/pci-host/pnv_phb.c:132:pnv_phb_realize:
  code should not be reached

After:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
  qemu-system-ppc64: -device pnv-phb,version=6: invalid PHB version 6

Fixes: e4e6db5283f7 ("ppc/pnv: add PnvPHB base/proxy device")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Narayana Murty N <nnmlinux@linux.ibm.com>
Message-ID: <20261215214043.72103-2-philmd@oss.qualcomm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/pci-host/pnv_phb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/pnv_phb.c b/hw/pci-host/pnv_phb.c
index 75f8b2a549..8695254c06 100644
--- a/hw/pci-host/pnv_phb.c
+++ b/hw/pci-host/pnv_phb.c
@@ -129,7 +129,8 @@ static void pnv_phb_realize(DeviceState *dev, Error **errp)
         phb_typename = g_strdup(TYPE_PNV_PHB5);
         break;
     default:
-        g_assert_not_reached();
+        error_setg(errp, "invalid PHB version %u", phb->version);
+        return;
     }
 
     phb->backend = object_new(phb_typename);
-- 
2.52.0


