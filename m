Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DE7606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 03:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=X/mJlqpp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgwNg-0002tg-FY; Thu, 24 Dec 2026 22:54:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xgwNN-0002hj-AM; Thu, 24 Dec 2026 22:53:53 -0500
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xgwNH-0002d1-E4; Thu, 24 Dec 2026 22:53:52 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=0QSjlnzEgkZveIDlB1yrqps/p1fEWqK8BBW+GLCBaHs=;
 b=X/mJlqppEQng88vhXc4kSHT8TlJr+3BCzcJggUp/b7mjt0eAG3ZdsOPctpYhoR5RJGGRxu4W9
 cTJFm7RDh8PZHFC+R/KMcquXHue3Mc+oQjAoMs28XwZPB+low+rCSaoJLK3yYjrAsaAcxljCjsm
 8mc6ZM4/KGunxWZS9yGmUcs=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jwWyC5vlDz12LFc;
 Fri, 25 Dec 2026 11:52:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 4608440575;
 Fri, 25 Dec 2026 11:53:36 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 11:53:35 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <jonathan.cameron@oss.qualcomm.com>,
 <armbru@redhat.com>, <michael.roth@amd.com>, <eblake@redhat.com>,
 <farosas@suse.de>, <lvivier@redhat.com>, <qemu-arm@nongnu.org>,
 <qemu-devel@nongnu.org>, <mohamed@unpredictable.fr>, <fustini@kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v4 11/32] hw/arm/mpam: Handle MPAMCFG_PART_SEL selection
Date: Fri, 25 Dec 2026 11:53:28 +0800
Message-ID: <20261225035349.2810321-12-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225035349.2810321-1-ruanjinjie@huawei.com>
References: <20261225035349.2810321-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.220;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout05.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Handle MPAMCFG_PART_SEL.  The selector chooses the PARTID and the RIS
that every configuration register acts on, and it is per-RIS: each RIS
keeps its own selector value and reads it back.

A RIS the MSC does not implement is reported as
Undefined_RIS_PART_SEL (IHI 0099 Table 7-1), which also covers a
nonzero RIS on an MSC without RIS support.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v2:
- Set the author to Jonathan Cameron, as the patch is split and
  reworked from his RFC; drop his Reviewed-by accordingly.
---
 hw/arm/mpam.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index b3344862f7..81a454f5d3 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -318,6 +318,8 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
             return 0;
         }
         return mpamf->mbwumon_idr;
+    case A_MPAMCFG_PART_SEL:
+        return mpamf->cfg_part_sel;
     default:
         qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", offset);
         return 0x0;
@@ -327,7 +329,40 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
 static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
                                unsigned size)
 {
+    MPAMMSCState *s = MPAM_MSC_DEVICE(opaque);
+    Mpamf *mpamf = &s->mpamf[s->ris];
+
     switch (offset) {
+    case A_MPAMCFG_PART_SEL: {
+        uint32_t ris;
+
+        if (value & ~MPAMCFG_PART_SEL_WRITE_MASK) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to CFG_PART_SEL Mask=%x Value=%lx\n",
+                          MPAMCFG_PART_SEL_WRITE_MASK, value);
+        }
+        /*
+         * RIS is RES0 unless both the extended IDR and resource
+         * instance selection are implemented.
+         */
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, EXT) ||
+            !FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_RIS)) {
+            value &= ~R_MPAMCFG_PART_SEL_RIS_MASK;
+        }
+        ris = FIELD_EX32(value, MPAMCFG_PART_SEL, RIS);
+        if (ris >= s->num_ris) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "MPAM: RIS %d out of range (num-ris %d)\n",
+                          ris, s->num_ris);
+            return;
+        }
+        s->ris = ris;
+        s->part_sel = FIELD_EX32(value, MPAMCFG_PART_SEL, PARTID_SEL);
+        s->internal_part_sel = FIELD_EX32(value, MPAMCFG_PART_SEL, INTERNAL);
+        mpamf = &s->mpamf[s->ris];
+        mpamf->cfg_part_sel = value & MPAMCFG_PART_SEL_WRITE_MASK;
+        return;
+    }
     default:
         qemu_log_mask(LOG_UNIMP,
                       "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
-- 
2.34.1


