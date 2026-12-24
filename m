Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2F6606A33A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gcOU+LUW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xghyR-0005Yo-NC; Thu, 24 Dec 2026 07:31:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xghxz-0005Xd-9w
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:30:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xghxw-000078-J9
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:30:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798115437;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=DrOjOJOox9P6Q4kC+b5Km0AJ4fJc9GKZF4926IUOYq8=;
 b=gcOU+LUWX5D/LaErnV9K+QvyTYqu1q2xhUd5GKnmaxaKJqNfrvhVkwUH8+/jx0va7Tewbg
 ZF1WruX0MqeXB0qsuSrdrRCFZ8hXW+EecYJRk+07ccoGA20saVOue0PtOZ8AfjLAL3zzxJ
 E95ed76V5y26XC6RfeBAI90Y+bBsZpU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-103-g4vvyjf_O4i5sCixwdbNFw-1; Thu,
 24 Dec 2026 12:30:35 +0000
X-MC-Unique: g4vvyjf_O4i5sCixwdbNFw-1
X-Mimecast-MFC-AGG-ID: g4vvyjf_O4i5sCixwdbNFw_1798115435
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C9F4D19560B4
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 12:30:34 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 96DF21955E80; Thu, 24 Dec 2026 12:30:33 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 0/2] hw/input/virtio-input-hid: add horizontal scroll
Date: Thu, 24 Dec 2026 16:30:28 +0400
Message-Id: <20261224-hscroll-v1-0-5d71d8d68bf7@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4asM/9pAHKTaXKV0UZOJjoiWTFsE8
 e6ldfkW39thUlQMgXYU+ajpuiBQXRHi+FgGcZoQCOz5UjM3brRY1nl23ZVTm33KXeNREZ5Fsm7
 /0+1+tr37SeLrx3EcXxtMcIprAAAA
X-Change-ID: 20261224-hscroll-892d7f0df840
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1178;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=NQjjyGVm5CeF2TNU4sUcrCU0GMtSeN7wqONrhW+D+zQ=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrLRBmWlEhXyVe6IrA65QUy35zebvQipySsFt4X
 zv0l1K+/16JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCay0QZgAKCRDa6OEJdZac
 5WMTEACKet+ifhXVSwVScQpuOMJ7NTvTht0IJvpEXCBupi+tvNnEwDAxUnjReYgd/s/R2PfDfXH
 Hx7eIedXYBRFm5ek8znAFcti5BbtQaTZyWktw70ZLidWZtSaNJPDi1ydgU/dXgE3NK3j/VR7OWe
 H6wwQQqSUEVio3RuWsD3da3iH9lziAMyp1tfY8jg92xVcCOL1mu5RHkLbDv2c0Buviyz1JgJ2EU
 kbhDH7A0oL53psRdGkORPToY0DTjmg/oiJrElYqCQSVOuynAjbmouHveNVn/5i8zB12beKkOGZY
 aVKTVlteX/lJ1APx9E2MsqXEC8BUrN7WSHmETqZBje7ebp6EuF7o2DtS/X5pt0l2hByODRl5nma
 Ta9jszcmkfHqcQgPyusrbFaJIZ9meIT5FxDh4AITxC6PdBIahvNPEDU6tCntXy0KuSnlJXGMGMB
 9hwMotLFEgcYNX2N/4RsneXQNSxv4S/O9nYdUf1AI2bdWR0Q0GpKbE6EXFfYiIH7HF7oefh31mC
 5SjgKqpY0oZ0PgQ8qbk6Ly06+v6EbnI30IL4dRXA/fiTIBF+VdvEmdl11wJdnFGXkFAnmKqHyc6
 Ox9/gx7kOAbM40NQ5LIlGOL81W2PQExGDt6LfPGmupcG9csg6ngn+frP3QjAEYTxWMrXk5PKw3R
 LSeM7hp5cTxKT1g==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first patch stops vertical wheel button releases from falling through
to the legacy button keymap and generating spurious BTN_GEAR_* events,
while preserving the existing EV_KEY capability bitmap.

The second patch maps the left/right wheel buttons to REL_HWHEEL and
advertises horizontal scrolling on virtio-mouse and virtio-tablet.  The
REL_HWHEEL bit fits in the existing EV_REL bitmap, so the virtio config
size and migration layout remain unchanged.

Note that with vdagent, the input is routed to spice guest agent by
default, which doesn't handle horizontal scroll, you must set mouse=off.

Tested with dbus display & Windows drivers.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
Marc-André Lureau (2):
      hw/input/virtio-input-hid: ignore wheel button releases
      hw/input/virtio-input-hid: add horizontal scroll support

 hw/input/virtio-input-hid.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261224-hscroll-892d7f0df840

Best regards,
--  
Marc-André Lureau <marcandre.lureau@redhat.com>


