Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEE0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bt4+Folw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2s3-0000gf-7Q; Tue, 22 Dec 2026 11:37:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xg2s0-0000gI-5L; Tue, 22 Dec 2026 11:37:48 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xg2ry-00053m-EU; Tue, 22 Dec 2026 11:37:47 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEUGIp729025; Tue, 22 Dec 2026 16:37:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=AfZNcJ
 eViCiQGpHyTr7c+w1azig3OZeYe7Sx/pyy4SQ=; b=bt4+Folw8+UIOLdXVZaEZf
 mmRqvoeRuRt4BDx6otYXFtTsVBTob96avM8sckXnrs9EF+31D6kt7wZXZyNg0zbj
 DwdiRsxRyRi7Cux1Ak8VsbJ2q8XwHYl6TDjBdSqfL3UkyAVFYvxvsts5xtqVdKuk
 dMd8ZWYyOtW9JpYWLjlCSWmywafFRdlsCJ6DNl3P+zxdQJs/JhYoBpd/iEDWeo99
 GhAUL14cuwGh9kfhoqqYPb/fXQJh8+o1TBUl9KQtRrGsT7oKfyZd3Ix79B11BbWG
 A0B7Kd6SCf4vTPfib2r6XHZ9sLWoNy7rsxUKLRn3+gxTiu3FpuzgVtq9kSnxL5MQ
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkek6c-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 16:37:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMEMOKk767863; Tue, 22 Dec 2026 16:37:43 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtghq3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 16:37:43 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMGbgMY12190220
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 16:37:42 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1945F58055;
 Tue, 22 Dec 2026 16:37:42 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 754B158065;
 Tue, 22 Dec 2026 16:37:36 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.124.210.80])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 16:37:36 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, sbhat@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org, clg@redhat.com
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
Subject: [PATCH v6 1/2] vfio: Export vfio_region_unmap() helper
Date: Tue, 22 Dec 2026 22:07:08 +0530
Message-ID: <20261222163717.30344-2-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222163717.30344-1-nnmlinux@linux.ibm.com>
References: <20261222163717.30344-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 3NFRNvYzU7l2Y1OSusS0CEOr07fBHhSB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfXwotUhv1DnZRL
 THIObpTyKYG88J9orAEjR28lEnVHdxefQsMpKjbG9bhKNmeiXYTI+a9K7r8aErk/V6bkVnCZiCB
 +19PSExHiXR4N78E/hMwQCY8ev6psus=
X-Proofpoint-ORIG-GUID: NdAmhJgDMOI19k10BWpnWUgdKqjGPujV
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2aa758 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=20KFwNOVAAAA:8
 a=VnNF1IyMAAAA:8 a=CDwUi8YWqjW8soDm93IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0OSBTYWx0ZWRfX9aTxYmvjKo0r
 6Ewdt423WDnNSWj9YzxHpt07hP5OXFcfcQot45Th9MB/w4fBB/SImhnq7520wzWz17jJ7DoVsJ4
 B3dqo0Yohkn/VTA0qJV0PeheXMBX6u4I8L++2QZKmwjrA4CV+XHCS2n/0SrMEcio1SZS7rLMwz4
 pxgmFvl/UOAX1toTfEEqa3FBZUsK/g1TuBW0or50GfnZzpEDK0kLSOkMsOVgARWdyI77UbXeW8V
 06Zpe2apcNQs1IOTv7PFt4OYswM4fIUuTVuFmxG1rlcrY8j3eWm98vrcRz90+2aFKXrUnQKoVmZ
 DXWlxq+eb/sQmazhWDAKAkZ4ag5UmN2HyTOH8lDodIHHI4sToP5jdfmcr+UcTTKlQaT0PRnNd2W
 cjT8Jmkawuo+BxkPkf8fzWerQMrIP67YOs9QQuyWOSCLqBGOIjCyWNGQtCDZS0aRYR1Hy4T5Qg+
 4l4h9/NNoc31MAdgqhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220049
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

Some platform recovery workflows (such as sPAPR EEH) need to release
mmap-backed MemoryRegions and their underlying host mappings when a
device enters an error state or undergoes reset.

Add a reusable vfio_region_unmap() helper to tear down the mmap
subregions of a VFIORegion and clear the mmap pointers, leaving the
parent VFIO MemoryRegion available for slow-path read/write operations.

Reviewed-by: Cédric Le Goater <clg@redhat.com>
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 hw/vfio/region.c      | 15 +++++++++++++++
 hw/vfio/vfio-region.h |  1 +
 2 files changed, 16 insertions(+)

diff --git a/hw/vfio/region.c b/hw/vfio/region.c
index 8de26f3d9b..3832984668 100644
--- a/hw/vfio/region.c
+++ b/hw/vfio/region.c
@@ -536,6 +536,21 @@ void vfio_region_finalize(VFIORegion *region)
     region->nr = 0;
 }
 
+void vfio_region_unmap(VFIORegion *region)
+{
+    int i;
+
+    if (!region->mem) {
+        return;
+    }
+
+    for (i = 0; i < region->nr_mmaps; i++) {
+        if (region->mmaps[i].mmap) {
+            vfio_subregion_unmap(region, i);
+        }
+    }
+}
+
 void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled)
 {
     int i;
diff --git a/hw/vfio/vfio-region.h b/hw/vfio/vfio-region.h
index abcfbacfff..8705c41c68 100644
--- a/hw/vfio/vfio-region.h
+++ b/hw/vfio/vfio-region.h
@@ -42,6 +42,7 @@ uint64_t vfio_region_read(void *opaque,
 int vfio_region_setup(Object *obj, VFIODevice *vbasedev, VFIORegion *region,
                       int index, const char *name, Error **errp);
 int vfio_region_mmap(VFIORegion *region);
+void vfio_region_unmap(VFIORegion *region);
 void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled);
 void vfio_region_exit(VFIORegion *region);
 void vfio_region_finalize(VFIORegion *region);
-- 
2.54.0


