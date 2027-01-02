Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C6F606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDsPzbdv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjtD5-0004bI-A7; Sat, 02 Jan 2027 02:07:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtC5-0003bG-9F
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xjtC2-0007aF-FD
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:06:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798873581;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
 b=CDsPzbdvCScR/VaQJVNHUaFxmgNBskY5iIn59bmjqI6WH4ezfaqIF8x7LWwfN6m/bJgTFc
 XHp3qwgjxk7xCUkll5pE+aE3BVLILh2KDhs4zq1LONaWhDdSRqFPY4JzFx/ysFiEG89ExU
 b3RXrDeMiCSBmzOPaK5/iUQVaXJwL8U=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-77-txCM4mN3ORSaOv3SVYM4hQ-1; Sat,
 2 Jan 2027 07:06:16 +0000
X-MC-Unique: txCM4mN3ORSaOv3SVYM4hQ-1
X-Mimecast-MFC-AGG-ID: txCM4mN3ORSaOv3SVYM4hQ_1798873574
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A8ADD180047B; Sat,  2 Jan 2027 07:06:14 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3FFEC3001D9C; Sat,  2 Jan 2027 07:06:12 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:29 +0400
Subject: [PATCH v10 11/26] docs/interop/vhost-user-gpu: fix DMABUF scanout
 description
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-issue-4848-v10-11-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1416;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=h3CEs8pN/FPWW/AxYHyRzaxvU5gfUAxl1YscrEz6cwU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8v/gwMqmVm6eq24t0xOiXVGgocU+ppHIfH
 q+pix8SFP6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5dmRD/0To44sJdkfYm5pC8aRecq8te0XZSY60fJw+afnQCbbQRneuNkYf3USwF5DmFVJtZ5kMNR
 11JzG1NEKTtz1VIaERrZdUxnwnANWotEyd/GzabHjbsTjXF7p12Oyy1ju/wUjF1wDYaiEEe0HAp
 yWBhuUv8HvI+tEJg118i/yQPQKnhV2Ty2HhaHD+1IfODzIL2exZbeZR14G9MdQ8s+f/PoRb8+CT
 pGaDiqDQCzwv+Im17/tQVu1t698R5ryyTDmZOhjyoBhrdB2SGQP9mEtM97iIqf/lTXsGUBRiN15
 7EeQdXYAM/gysa9mM2FaRSFvyjpC5k7lDfBGgiqzMlvFpDbMbJ4+RdLOs4WfR+0LQ5ng0xEEi9e
 H/NI3O/qO1REW1gXwpPqsDGrYrO6Ze+mrlMnbs4wzy3LgnPCW86P20aFhU927cXQhO94T2tc97L
 vYs6ySL2mIZDgZFdv9pwu+PwHI6XhoD2T5qjdZLO1Y5VzzzbWjVmj8j63Gcr7NmXUDG16hIMGX2
 gDpiBM+msEgmZspzUZIrn72Oi0o5DDhoSJ7dmhBgwA/cocQkRWACLFkC6XsTyi8KOJ+blLLHmE6
 cKDu5AG28hJFKmbZXHaHRNYm+IyH4ngnFfZPE4KdvHtuyeLfsWmkDvCILEVoWH40dsTYSJ4sTMh
 KLU2tQ5pwaXkmaw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Fix the fdh field name in the VhostUserGpuDMABUFScanout table. Add the
dmabuf_scanout2 member that was missing from the VhostUserGpuMsg
structure.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 3035822d05c5..6e65a1b78741 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -110,7 +110,7 @@ VhostUserGpuDMABUFScanout
 ^^^^^^^^^^^^^^^^^^^^^^^^^
 
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
-| scanout-id | x | y | w | h | fdw | fwh | stride | flags | fourcc |
+| scanout-id | x | y | w | h | fdw | fdh | stride | flags | fourcc |
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
 
 :scanout-id: ``u32``, the scanout configuration to set
@@ -164,6 +164,7 @@ In QEMU the vhost-user-gpu message is implemented with the following struct:
           VhostUserGpuScanout scanout;
           VhostUserGpuUpdate update;
           VhostUserGpuDMABUFScanout dmabuf_scanout;
+          VhostUserGpuDMABUFScanout2 dmabuf_scanout2;
           VhostUserGpuEdidRequest edid_req;
           struct virtio_gpu_resp_edid resp_edid;
           struct virtio_gpu_resp_display_info display_info;

-- 
2.56.1.663.g77904e546de3


