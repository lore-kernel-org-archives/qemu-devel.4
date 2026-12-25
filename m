Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9722A606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 03:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AhYRLxfC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgwNO-0002iU-By; Thu, 24 Dec 2026 22:53:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xgwNL-0002gF-61; Thu, 24 Dec 2026 22:53:51 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xgwNG-0003At-A6; Thu, 24 Dec 2026 22:53:50 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=dE6w9kRRFJ/uq79oO0FazfSFjrlIxIc/wQlC6Kj0nrg=;
 b=AhYRLxfCllkO8GgeZX7FbRga5OAOEqYqXEbI+Lu2QZxaF8IxH9MHZdIXa6nwYtrR5gb+HcRjt
 mVQetZsbXajXSXltPx9xJy/IPOiDmFgrTvbkvM2HnK2Jc3pMn790QQbv64JFuyd1Mv25AVbQShO
 hKMTop6yqXVw4JIX63sq27U=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jwWxv1qcFzpSwS;
 Fri, 25 Dec 2026 11:51:47 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id A136E40537;
 Fri, 25 Dec 2026 11:53:42 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 11:53:41 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <jonathan.cameron@oss.qualcomm.com>,
 <armbru@redhat.com>, <michael.roth@amd.com>, <eblake@redhat.com>,
 <farosas@suse.de>, <lvivier@redhat.com>, <qemu-arm@nongnu.org>,
 <qemu-devel@nongnu.org>, <mohamed@unpredictable.fr>, <fustini@kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v4 23/32] tests/qtest: Allow MPAM table differences
Date: Fri, 25 Dec 2026 11:53:40 +0800
Message-ID: <20261225035349.2810321-24-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225035349.2810321-1-ruanjinjie@huawei.com>
References: <20261225035349.2810321-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.218;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout03.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add empty expected files for the new MPAM and PPTT tables ahead of the
MPAM ACPI table test, and list them in
bios-tables-test-allowed-diff.h as the bios-tables-test process
requires.  The test case and then the reference blobs follow.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 tests/data/acpi/aarch64/virt/MPAM.mpam      | 0
 tests/data/acpi/aarch64/virt/PPTT.mpam      | 0
 tests/qtest/bios-tables-test-allowed-diff.h | 2 ++
 3 files changed, 2 insertions(+)
 create mode 100644 tests/data/acpi/aarch64/virt/MPAM.mpam
 create mode 100644 tests/data/acpi/aarch64/virt/PPTT.mpam

diff --git a/tests/data/acpi/aarch64/virt/MPAM.mpam b/tests/data/acpi/aarch64/virt/MPAM.mpam
new file mode 100644
index 0000000000..e69de29bb2
diff --git a/tests/data/acpi/aarch64/virt/PPTT.mpam b/tests/data/acpi/aarch64/virt/PPTT.mpam
new file mode 100644
index 0000000000..e69de29bb2
diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index dfb8523c8b..a091c0ef0a 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1 +1,3 @@
 /* List of comma-separated changed AML files to ignore */
+"tests/data/acpi/aarch64/virt/MPAM.mpam",
+"tests/data/acpi/aarch64/virt/PPTT.mpam",
-- 
2.34.1


