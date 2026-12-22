Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B147606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=trfB31Ak
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxu6-0007co-3S; Tue, 22 Dec 2026 06:19:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxu4-0007cX-Mu; Tue, 22 Dec 2026 06:19:36 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxu3-0007rK-4W; Tue, 22 Dec 2026 06:19:36 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UO3L3011136; Tue, 22 Dec 2026 11:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=mjUiipHa8jK7stSVl
 IlzO/QAlezryTtMhVf3ww2UBgM=; b=trfB31AkJatF/fcb04rL9jM0K18Ld2+Rv
 hm3+vo2tZlmgPGzWa5AxbEStjidMyRU8N1N6eTNfU67ShqEz6u1bFUEYIyQyTg+g
 uGos7oQXn4YVuFHWK475hu31BqWMk4dlNmTb4TDiTL8HzkGHOHVkj1SOlKl0wfKf
 xWFRztSJOjiqhiB9ViA5tn8UXqA1hOeK8/9r+dnmJLCOIfKTZR94zZLCEf1NBK+F
 9TtizbBFK0pi+7XkfkKdbwK0m9lYdlTyW99hynlKxkHOx5eGOt/8DplgPQvKCIJv
 /ZGzaZy3WnWhmZdL+jzqGNVDJJUNRuFU+DkLY/LEfmfCRD81ZYr/g==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sftrsc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 11:19:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JQAY3624130; Tue, 22 Dec 2026 11:19:32 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg0abd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 11:19:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMBJVCV19399332
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 11:19:31 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 294C958061;
 Tue, 22 Dec 2026 11:19:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DBEBB58059;
 Tue, 22 Dec 2026 11:19:23 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.124.210.80])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 11:19:23 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, sbhat@linux.ibm.com,
 mahesh@linux.ibm.com, sourabhjain@linux.ibm.com, adityag@linux.ibm.com,
 npiggin@gmail.com, harshpb@linux.ibm.com, alex@shazbot.org, clg@redhat.com
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
Subject: [PATCH v5 1/2] vfio: Export vfio_region_unmap() helper
Date: Tue, 22 Dec 2026 16:48:39 +0530
Message-ID: <20261222111852.22209-2-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222111852.22209-1-nnmlinux@linux.ibm.com>
References: <20261222111852.22209-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: a43vk1e4xi3dnSsVrWjXP1EiBvyWro5q
X-Proofpoint-GUID: -lE0m56p0d6i_v4SC03tAo76ODbUC_tX
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a5cc5 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=CDwUi8YWqjW8soDm93IA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX4SH9L38DFvHb
 MXxxMyGfnQ7AbXAHePEkrvbJJDjzqrCl1UtsScfH4E4Vfs7sA0E65oaAN9XTjL65w+fZyoTbkYX
 7m628dj5Qd8Nmgr46NNU/ubYQHt4ddo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX1eFlKtvG6oBO
 CvCLy/UjxaWlKhoqQx8/AI58RAVIZkX8O11sgpkA7EdijgdpX1uJYuags/D0yIDWhUmNDZPf+EP
 4YUttQu/hhrrcd51oIS2kqKaiOeufS6KNBQQXVMoY9EKr9eGme34qb+f6Hb/heft/+4ynT6mHDH
 A5ZGRScp8u9Q5gfo0xvgRcJ/ZJ41d7awdGfT5Cnwy7orounJaCKdqhCLWHVG3gTnCypu2gq2tI2
 aRk51FPdfUTOt4Zel3E1BVvS178CnIgvuC8z/9fqU/CWRwtzLL9CcatzLrN4bs0+ld3Q12EZUrU
 c6wZh/LKx7lwhzORdk8u2k7+2zaVoRQUxNm8KYC/wwyftfxnUffdvgtcbV5iUwOt3BxxE61kLAP
 ir7Nv2bwP/Gke0gXNT0xvclc48kupctiAbOA0kKhPoBTgmFbmxaWS9yV9J/mC1kEVRP4ugPwUO8
 tyQ1xHocTlv5Nm3VJlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220027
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


