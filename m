Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7567606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QUalI+JF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjcHv-0006m3-S1; Fri, 01 Jan 2027 08:03:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcHJ-0006EV-FD; Fri, 01 Jan 2027 08:02:49 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjcHH-000653-Ox; Fri, 01 Jan 2027 08:02:41 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0TrD3807221; Fri, 1 Jan 2027 13:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=lOUUGbQ4SCWmjztdd
 FLUO8xFZyQJ1vnDSfPh8c722aU=; b=QUalI+JFmaUiszguiNLm/YgJcAyOmsf2G
 VQ3jgT8Zdpg4v558eyWlnvovNtZp7KxvGIp+kyq9lepzaU8QSWBz3oH2qyEWa0Xu
 vZOO9N9v7+4vCvkYG+B5o4z2UxmsFCOr//NmU1enP09qw2lmwlrIFWzgnKrlEtuD
 q+YBeM5TNywj00M13RVuuv+f29t0XGGgZ2H4F7A516ZsYQHSBC3vTaRcCvZcAWJP
 YWFvCq4RG2T7SPr0+lOhmDS7PUZZKQyFQe2fWXqs3aX1PwkdD+0ubJ/yjWUphDGg
 rULgkPE9sq/jxBOBwlG5SAQ6MwTM+joJWLLYZiqkz0y9ojPlD9WAQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt534595j-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AnLw33175685; Fri, 1 Jan 2027 13:02:30 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9rt2y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:02:30 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701D2SX954329790
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 13:02:28 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 42FE758083;
 Fri,  1 Jan 2027 13:02:28 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 030A158082;
 Fri,  1 Jan 2027 13:02:23 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.150])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 13:02:22 +0000 (GMT)
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Utkarsh Verma <uverma@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v3 5/5] docs/system/ppc: Add Power12 to the pseries supported
 processors
Date: Fri,  1 Jan 2027 18:31:44 +0530
Message-ID: <20270101130144.32963-6-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101130144.32963-1-amachhiw@linux.ibm.com>
References: <20270101130144.32963-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfXxd8eKZaN3YOV
 wRthKJGJ645mGyLKe+2LVfcfyFFqDYGz9UaKhgXrXvr4FNq+K/bTPcMETFhRKiNbC6o3DdpRrXv
 wLf2mrNBBgENkCdxH74VN9ru+/m2S/3PMYzM0U3Jro4SAakZD5PG5YodiqSZRC9ZC3e6CqPvpYS
 1qY1MhyS0qZb6NOWh/V1jWZrgI/Qy4c6RXMwL9L11OjkBUCqSwJCDpy9/r5Rgcrylv6tp2ZUlqc
 6jXs/WlDG3y45SFZ40gV/U0T3Rmx2rf3FqO9GwVIfGZ+6H1+RZszlGFHhzk6M7VIBbi/jGohb/t
 9l5zhb7G28nEHeu1mafGkRtdRWaeTCA/7DdNQ7abV2WtfRKOdZ/h4o3tQEe6IO0JNuHd6T1ds4w
 c17Y3kN31Vvz3EOzjUS4oew9zWpGSm/zDxOTvlKuiNmtCKHxuF9Z7ZNxLYrl+t41hhM7DnXQe0y
 rSNy7F3btzXkqmz1r+Q==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37a3e7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=Id8vJWEFamwk5qVMAVcA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: Nu6zTUpyxQzVTnP3aJQz-Nl35my7OQlp
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX0U/D6p0FQXIq
 bVi9gCg68DQIsbH+LJmZYOWc/PDOJy72kX6UOvw1HGZw//tZ1h3RAdMl3jOAwGhyle7rYn+V0lh
 zOWgXqNQN4l2zLg+4DMHCbQc9TlyVXo=
X-Proofpoint-ORIG-GUID: PyC8YQ3g6GoE5EkuOIeqL5Pn6COExVKk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

List Power12 among the processors supported by the pseries machine, and
among the ones supporting XIVE.

Tested-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 docs/system/ppc/pseries.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/docs/system/ppc/pseries.rst b/docs/system/ppc/pseries.rst
index 8bd8eae617d2..c73cd046b39f 100644
--- a/docs/system/ppc/pseries.rst
+++ b/docs/system/ppc/pseries.rst
@@ -20,6 +20,7 @@ Supported devices
    - POWER9
    - Power10
    - Power11
+   - Power12
    - Support for POWER5+ also exists, works with correct kernel/userspace
  * Interrupt Controller
     - XICS (POWER8)
@@ -27,6 +28,7 @@ Supported devices
         - POWER9
         - Power10
         - Power11
+        - Power12
  * vPHB PCIe Host bridge.
  * vscsi and vnet devices, compatible with the same devices available on a
    PowerVM hypervisor with VIOS managing LPARs.
-- 
2.54.0 (Apple Git-157)


