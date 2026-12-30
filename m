Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51183606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z4MIvrEp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqdj-0000zv-7f; Wed, 30 Dec 2026 05:10:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdV-0000l5-Rt
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xiqdT-0004m6-9N
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:10:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798625422;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6XZkjoD6JbA8xPpRcERvY2OpADQzn7vNkjMK2GSz+Ik=;
 b=Z4MIvrEp81FBuUlXhN0FNCRv5W8vLksOTS2eMjaBZ1HIFhLl5RQ8LXqs0i1j5uk0mbrHIb
 kEqlb8zMM+YrV0Sz5J433mZkGdogpMFmiTNH3cuqr05HKTmBMTXAkocuz+yvRhWYBnhE55
 wAmYadZmH3cP2CvjYrnG/4G4PgcimWQ=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-319-5aVFfLqoN7ScTTcgwCqYBA-1; Wed,
 30 Dec 2026 10:10:18 +0000
X-MC-Unique: 5aVFfLqoN7ScTTcgwCqYBA-1
X-Mimecast-MFC-AGG-ID: 5aVFfLqoN7ScTTcgwCqYBA_1798625417
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 44DBF1956046; Wed, 30 Dec 2026 10:10:17 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2295A421; Wed, 30 Dec 2026 10:10:15 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:09:05 +0400
Subject: [PATCH v9 22/25] hw/display/vhost-user-gpu: free the pending
 scanout surface on reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-issue-4848-v9-22-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1005;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=cnkunQ8Mo5HiHHh8Frc5L4DdfI2gqxzdM6IRNL0osRQ=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg8/gygF6t3mPaB52jUDlzd74mb7Semm9G8d
 5iEk8FTY8GJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYPAAKCRDa6OEJdZac
 5W7+D/wOH8JaU2Wa4C0EtxcRFoJSQZaDVQ62vgG4W/yM4AXDFHJKu+ma3JQKAT+lnUDGPsMZb7m
 YO6wOoJzNu0Dro28fDTG7RdSAXslgGYpCmg5r4qJY8k6SeYq9lyBEx2MX5u/s3yOmZfh5HuWFd/
 R/asO8zR+Z+Ap2nIq4IbGslkJEdr4Y/Z7FuQpRcdg3+4ltzfaQ0u0sDDLOyWxhhBbbWscobk0dF
 OTDrlnREMCdtdYY3yJceqIh1yf5qNGFlME1L4wszZe8NVUD8xlZ8Cz/qlvv/2lDy2/uBEbPhtEd
 9tEfmQdoEgmgaQORu6sJkupo2PTY/ObBzc78m8PM3Tk6IkU6vDs/1pZkp5G0pZq+P9Kvx/iEN6p
 4NwACbr929H3XSS9Rdu0vhpmyd7PS0p9L1uMiLFVIC5GWMLhkoIK+oqAeQb0kaRuYWadMzEJSh1
 CwcMvQvRA8rSSsO+di9j1pU/krW01+KS9Q3ZtMx4BdmkIkErETswFSLNr5jzWqE2tCWjdmcNDPX
 OdShmEStclgQBjbd2OLmH6r5bYFnZ41i+dLMGqe9CZTWLS31+TsriJVCKJ7Y1YOnBPdJqCnQpKy
 r73HDoqYFiLQqRw1gGA2Z8zKyPKTL7b6Ie3JUBJ3cj/Wo/7gLU5JLZF6Fat3CW4szHSug6QvI2n
 RM3FPMwMpsEU4DQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_gpu_base_reset() clears virtio_gpu_scanout::ds without freeing
it. A surface created by VHOST_USER_GPU_SCANOUT and not yet installed on
the console by an update is leaked on device reset.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 8248bec1e217..2379aa2b9e58 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -744,7 +744,11 @@ static void
 vhost_user_gpu_reset(VirtIODevice *vdev)
 {
     VhostUserGPU *g = VHOST_USER_GPU(vdev);
+    int i;
 
+    for (i = 0; i < g->parent_obj.conf.max_outputs; i++) {
+        vhost_user_gpu_clear_scanout_ds(&g->parent_obj.scanout[i]);
+    }
     virtio_gpu_base_reset(VIRTIO_GPU_BASE(vdev));
 
     vhost_user_backend_stop(g->vhost);

-- 
2.56.1.663.g77904e546de3


