Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56B8606A33C
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nLZCEQ22
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgFfj-0003jz-AN; Wed, 23 Dec 2026 01:17:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFfd-0003fe-RQ; Wed, 23 Dec 2026 01:17:54 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFfc-0007as-Bj; Wed, 23 Dec 2026 01:17:53 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41S7U2434393; Wed, 23 Dec 2026 06:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0yjk+F7Bs7NIxkKTl
 cq5SHC8R3FlazdbGwLEgMBFugI=; b=nLZCEQ223WjBks5BQYVi8lYal8jiuHe9/
 2lzlCptlKPPni+wnYWCn4NNTQmrPManBoka3jx3PNYhdU6pykWTR9VApiau73mJZ
 yfYEVLFqMD29UqZV8zPp1WDor9nPwJucHd25UqsqoPHA84VwQ7eYBCw3vdQEaROn
 9Qy6nSXU56yz4lcXGEVF6qx9C2P07cbjl1Rhh9vazm3ehBE7nAB/atB8bfsdnGkk
 jWdkMc7SqUbmNP+w/CHPB/0+07vAaMReCUJtlOvu/z+aZHb3jUwvLoYaUKHfhDg2
 Eln9xVN0bck04Wxhs6ZWGHHIDUkgjIoW/9YMYP76b0Ay63+JGfADA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uex1wy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:50 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44Fxi1745223; Wed, 23 Dec 2026 06:17:49 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g20g2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN6HnnR32375476
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 06:17:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ED2F858057;
 Wed, 23 Dec 2026 06:17:48 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D447C58061;
 Wed, 23 Dec 2026 06:17:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.52])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 06:17:43 +0000 (GMT)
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
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH 5/5] docs/system/ppc: Add Power12 to the pseries supported
 processors
Date: Wed, 23 Dec 2026 11:46:29 +0530
Message-ID: <20261223061629.35016-6-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223061629.35016-1-amachhiw@linux.ibm.com>
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfX5ZcbZXQWxNQm
 lJzWdvQ/iW5Z3b0dq9p2OYAthAUfHoAuHw6+Z/ennCENeDWTza5JJ0Iv/LM6kwF0MEeBjcNBYCZ
 2Zw3urKzoaFvQTsEhmTqk8Ttbt6wzzp9T3LmUluEpmCu+EjrjrMcD+CoGtjbzysURYmat8EM3dN
 A0bmY6r//os2Zw+C3pynBMDihq6ErNhr0msvUXYaZZ1gC4V/itPYxB1JgNAqJkZJj7aNkpjzRAu
 HNvTBBBBC716N4f2m7J3tN1LPJ0dF5Z1yMKHCJlv7ZhE3vevFQ9mi9i4mZCQd6weyhuvzqB0fhW
 orS9Y3j8goSqM9MfO/Ka9VVFYpw0TIwXGTTImXgSW2heIx3Ss5h7bsqllH98PbKpre6pztib5qx
 +tQIKrQD7vzvsZQ0w+6Bpe1ZRGnSLZ/EfABwtcn3C0Te5UD2rgSfX7MaQ4BNEr+ojkK9y6zGkdl
 4dtYJkT7TYGb+pJstWw==
X-Proofpoint-ORIG-GUID: TCdUEl56-dndkbuEBXFr2O1r_7j_ln6U
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2b678f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=XcvrRFoPmXXz9YGeyHYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfXwlnUNaSh4ZG/
 z2MGtjjUd42/dwWZln1RkUuyZjnfTl5nrWFvbihZpKRrJQN9cKzT8VrMJshJI1+DKIIP3T7EUSR
 4h3o2DQ9yog8/JW++OulpQeHpZIB0O8=
X-Proofpoint-GUID: lJvlojsQNTWasfbvY0BCYuh7VEBvV76J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230021
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

List Power12 among the processors supported by the pseries machine, and
among the ones supporting XIVE.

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


