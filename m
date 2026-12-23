Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84CF606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jnLrtg5+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgFfc-0003dt-31; Wed, 23 Dec 2026 01:17:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFfW-0003cI-VD; Wed, 23 Dec 2026 01:17:46 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFfV-0007ad-En; Wed, 23 Dec 2026 01:17:46 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN418rI2373655; Wed, 23 Dec 2026 06:17:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=OHAv6gjL0yvtvnJDV
 hvkULWnNJrC2lzfQgP84q+rfMc=; b=jnLrtg5+QNbqT4QOpTCwFng0nrn5By3rm
 +BiDo7HNmLM+jTRAKk1YF7qovWG7W6c/UEu7yYAHkQ5BFHkpBMncyiWvnlOWenIV
 dW9rzQFjPqqAoo+AUCe5isa20K/6SEIqSkQV3fHEss9WANLC1jLjEhcbIi4xFHuS
 2V4bBH4dy/GWKWRfAtx756CRoaZhP6iUpM1NhrreYl2kesfbkyx7fkYg74piYD9Z
 qpEPCf9lG/5CbbQdj4MM42CAGbJyfvYYSffWrQI0qqLiPWKxe4K5mcu/JnbN9+kh
 Ih2pAbU3WtktJTzIiZ39hOCcajXpO+t/FZYDhcnCtKd5Jk4rzmSCA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefnad4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:43 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44Rba1745331; Wed, 23 Dec 2026 06:17:42 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g20fp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:17:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN6HfNp46137818
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 06:17:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B3C6258058;
 Wed, 23 Dec 2026 06:17:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4A6D358057;
 Wed, 23 Dec 2026 06:17:36 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.52])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 06:17:35 +0000 (GMT)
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
Subject: [PATCH 4/5] ppc/pseries: Add Power12 cpu type
Date: Wed, 23 Dec 2026 11:46:28 +0530
Message-ID: <20261223061629.35016-5-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223061629.35016-1-amachhiw@linux.ibm.com>
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2b6787 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=JjSFia_gR5KCX50WauoA:9
X-Proofpoint-ORIG-GUID: NdKBwZ797rKFqFiC9jzOP4Q2G72bWSqw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfX1nAFfKNXPJDn
 jo6mUyBrkkwgDAHPrPjG1kKCc/UEz+GIlEb+1hdKe8sO5AeTDcEaL7LK7wksKJu3HOW6uAolQ57
 RqBhg3ARUpZfDtKpvYQDMWLMXNvW9T5W5L047BD9+R8OmXPVqg5V8/IvpeDPQYWR0BJsVt687HN
 QqwRb6TsUW0WAEmLEboOU9G56vt+LKBB+JiobigaD7QQKOzV7kzhb4fhGyonB0536HiBmf7rJJs
 25j6KDN3sHRlLf7+YnBCOc32iwmk+uPyGqoLn8NFg1O+QY1SGZS6PvFJRPdpSE8krtTK+2ZD1mm
 iMnnDve2CMQ8DLCSkF/Evhutwl3hFYu1nb4/dCX3TrWlMTQVp5y/RDpM/pgxxpoMaUMQqiYTap4
 kIk4RWb9d9v3Qscakzt87WqEZjNft292ISVFr0nADRmlEUInOFg2hOmQtHQ7RPj/uTTHQXkzs7E
 8HFeTFhHEG3/0bLIaRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfX57ZXNi4g1SqS
 kRe4oX306+llDuVIr2jpC3KnggQNDbJWD7cNdaGbfkiwBuzH5nw9HlytJpQO1Q3kAeHnoE0gjsf
 wY6Dqv5cy8zY33xG6YVWE2tKHKiH2kE=
X-Proofpoint-GUID: hPAYd6pLlSEwL6RworxgCTKM94W8Njy8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230021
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

Add sPAPR CPU core definition for Power12.

Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 hw/ppc/spapr_cpu_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
index 9a9351991c95..ad00857aa4cb 100644
--- a/hw/ppc/spapr_cpu_core.c
+++ b/hw/ppc/spapr_cpu_core.c
@@ -412,6 +412,7 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
     DEFINE_SPAPR_CPU_CORE_TYPE("power9_v2.2"),
     DEFINE_SPAPR_CPU_CORE_TYPE("power10_v2.0"),
     DEFINE_SPAPR_CPU_CORE_TYPE("power11_v2.0"),
+    DEFINE_SPAPR_CPU_CORE_TYPE("power12_v1.0"),
 #ifdef CONFIG_KVM
     DEFINE_SPAPR_CPU_CORE_TYPE("host"),
 #endif
-- 
2.54.0 (Apple Git-157)


