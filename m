Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD63B606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gORd+B4b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtD3-0004SY-Oi; Sat, 02 Jan 2027 02:07:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCZ-00040e-Ta
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtCX-0000uA-3Y
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873612;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ho3h+TDwts4SBDlrfQpjjAwxYf6zf1XWCRRKkczoY/g=;
 b=gORd+B4b2ksYIX+DDXgwaOFLFZOeGW7FEwmGLfOkN1TP6Aoe2o+JFsQmhp+XzNesLTkX5F
 TIvatIjLF11fwwW0f9ZBXCEzMyZ1wPPC4Mu2OrgHr6ol2PfkcrHEQqj6f5aRZNHRnJ7LeV
 5gWdlZbDLf28XrvHbstnTFR4nMPKeTY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-362-0TvZKNLvPcyMvxiHNj_UPw-1; Sat,
 2 Jan 2027 07:06:47 +0000
X-MC-Unique: 0TvZKNLvPcyMvxiHNj_UPw-1
X-Mimecast-MFC-AGG-ID: 0TvZKNLvPcyMvxiHNj_UPw_1798873606
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 003CB195608B; Sat,  2 Jan 2027 07:06:46 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E3A7E1804724; Sat,  2 Jan 2027 07:06:44 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:39 +0400
Subject: [PATCH v10 21/26] hw/display/vhost-user-gpu: release the dmabuf on
 a 2D scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-21-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1194;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=zg8HBcPIRmeriugtbVCniyEUderoHp0mkAFIJSFQ80c=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG90lHcqNsZq+bRCUuYUu4VvSa0JUTXt7HWH
 ugiq8nBh3SJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvQAKCRDa6OEJdZac
 5T8qD/98DnKZz68XJ8bm4CjGp/LYdRhTdCAttVCMVCqaKZUzDb7WIegycDvXvLq+zg+oY3uLRHQ
 AHzIdeSjuBMpaoM1fZH7lAWmenFTeGs16P1dJuul6F85By6d0RVlafssDZlRdltCXCgsN8AJKNX
 zhYP8c7hLYTlN0uDq2x8rFShzqTb0Q4jdMiMeYscOu6LxntUCUZ2deKsft7U0Kv8Hff/Svbh/9J
 k2+Q06VORTZ8o/BoZpjcj+NDcSpJ7pNrPdLc/XHWCgzG3A/+d2riV+lqSidrrpQOpMi5I2SVqVO
 wycpxDOh1gvB5YNmMj1W7EegKaMGmoP+moUq3MA94WT60peESX8MuJi0Y8aNqynb1yqEjncGA9e
 HmmMtMdgqYKYvSHOxoUyb8l7n0J8XtBT3/zRoIXD/Bx0il/uNbkVmRstQsrUv8XbQbwpwBPnHQ1
 JmQFdBmx5CIGkMycW4yjShrjjTeeQT6MuUFZZB7iDYCiPP1caDBNEZxOXy7/nnIcU8elp8/PnG3
 eDweeV0rKZ68ggbgoofRHgK7T5a9BWrhLp85pVKQIivK4xZmqlvGo1ijgeHEOP/kw1LbfZEbMCh
 ztGXMT6f89m/Nj0n/Js2HtfCzt00cbrQtcnWBS61+RATuh3EEzQqFidrsJ+mVXj8jN8fBr0jPBd
 3SaFAAQ1cSjCZog==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dmabuf of a scanout is only released by the next
VHOST_USER_GPU_DMABUF_SCANOUT. When the scanout switches to 2D with
VHOST_USER_GPU_SCANOUT, the previous dmabuf stays in g->dmabuf[], still
installed on the console, until a later dmabuf scanout, if any.

Release it when the 2D scanout is set.

Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 hw/display/vhost-user-gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
index 6233a0efc3bb..e30b1bb664c0 100644
--- a/hw/display/vhost-user-gpu.c
+++ b/hw/display/vhost-user-gpu.c
@@ -297,6 +297,11 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
         s = &g->parent_obj.scanout[m->scanout_id];
         con = s->con;
 
+        if (g->dmabuf[m->scanout_id]) {
+            qemu_console_gl_release_dmabuf(con, g->dmabuf[m->scanout_id]);
+            g_clear_pointer(&g->dmabuf[m->scanout_id], qemu_dmabuf_free);
+        }
+
         vhost_user_gpu_clear_scanout_ds(s);
 
         if (m->width == 0) {

-- 
2.56.1.663.g77904e546de3


