Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41E2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=gh.thomschlie@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FGlpH/4B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg8OB-0007DV-IY; Tue, 22 Dec 2026 17:31:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gh.thomschlie@gmx.de>)
 id 1xg71c-0006sn-B7
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:04:00 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gh.thomschlie@gmx.de>)
 id 1xg71Z-0003Vb-Eb
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:04:00 -0500
DKIM2-Signature: i=1; m=1; t=1797973434; mf=PGdoLnRob21zY2hsaWVAZ214LmRlPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:jUN3ihJmKKF5YJhlFoN+2tUBel54
 O0cVYUzNw/C9tFw7oyauTWXK9XyapaZQYbNTXHID88osyRomwvy/QI9ps0DTF/4A3G3u4TYYPxB
 lUI4ur8x8Zzlfe5TiU60jtNZC3Zq1CEHvO2OESr09cfXhtF3R3xApIUOJ6lgaqQW0FzL49UJk+q
 YTs9yQp7ouK4vWQ/a56kTaPoaQg7mP2N/ds8kcwfeucW1TahzFI+5++OGvKWa0I1gqJ72ev+JDS
 0z6T4E8YJXAtLybhORBXfNMVDreap4zAQhBWJ9YNIZNs5w0KGsaXd4T0km6wtKl1k/7xYl5XO6d
 tI++QOaxLkX0bQ==;
Message-Instance: m=1; h=sha256: pVbJBEkKXeEDtIIing8xXeovRPvyhnS6U3YzYDfEgmE=:
 ExJb+A0eXFABLgnpx8Hnge8MjR5uxs7bHMj9jN8r3U8=, sha512:
 sEt/2ycT8m7dUEWcs/ADIca96FPYeKE3mCu5nkbAEflLZGT+EMREb6bbadup5IfGuMXfRYhSa2kVUahjNurJ6A==:
 ZmyckQuGBh6jrjuqLClDjc8I2GQQI8bxzJ4KRNBScnAYEfZp+P7axBLdlTXZYnYyEnfop9JM46qtabXQ9GO2QA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797973434; x=1798578234; i=gh.thomschlie@gmx.de;
 bh=H2wde6tsKCsM1MM82Y/7nMLK/BRpVUENo4NNcIRxp7k=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=FGlpH/4Bvc0u0hN7Ydktup3DSj0PhRA2N9FjhcJcPdwmufLd5bJejlobm6qJAqMX
 MyrvxLN2qYodklSogIaS/TnmzBn0ecgdZpebO+hOlowdO0JSy2k8w2MhWvRt1OwVr
 0OmdfhZ+5W7kx5zXUS/JYJ+sgCwxVrvcR+aezTzW1/zXIi/sMh16Bhu//he7BPWDM
 OaiJ6RZ+hrZGLXBmIU8UiqUqoaE2nvd0AvmbGF8sE3JABtBpGW7XxDK+9GvSU3zJd
 CdY5+sg4VzoYVR/ljE0GhVPKWYilhipW4b/ZYq9GdfJ1GeX2vJYea4gJqSfaRE4v7
 xsXaSPQbj+rct9q1oA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1McYCb-1yELmG47u1-00ky8o; Tue, 22
 Dec 2026 22:03:54 +0100
From: Thomas Schlieter <gh.thomschlie@gmx.de>
To: qemu-devel@nongnu.org
Cc: thuth@redhat.com,
	philmd@oss.qualcomm.com
Subject: [PATCH 0/2] usb-host: fix SuperSpeed isochronous endpoints
Date: Tue, 22 Dec 2026 22:03:38 +0100
Message-ID: <20261222210340.2951606-1-gh.thomschlie@gmx.de>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:+MduZmEx0x/RUvgdh1cCN/deTs/f5zBHY+F2PkYF7hiq8FXK3NY
 lyTUKwB2Cti4Vqsz6N2R2gL/t+y4WZ6CnmTug3xcSxRGvaZp6keX69D056qkUDDZDZv1llV
 iieV/kbtoWmJX495SO/lfqerLwmW3CeU9AH+f7xAZg4QTi2SEuomUK5tX3QY5AdD4SI3utU
 rmekAUVBIwgl/3epbDbxg==
UI-OutboundReport: notjunk:1;M01:P0:zyJDEBOU6CI=;TIxdFgSCQjKTST+tnV2vN8ZcTMF
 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
 J+bTHqA1dVg55td
Received-SPF: pass client-ip=212.227.17.21; envelope-from=gh.thomschlie@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 17:30:29 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I used an Elgato Facecam MK.2 to replicate the problem.

usb_host_ep_update() determines `max_packet_size` from `wMaxPacketSize`
only. host-libusb transmits one libusb isochronous packet per service
interval. The host then requests 1024 bytes per interval while the device
sends up to 49152 bytes. The webcam resets after a few seconds.

For USB 3.x (SuperSpeed) the burst information is in an extra descriptor,=
=20
the SuperSpeed Endpoint Companion Descriptor, which contains fields like
`bMaxBurst` and `wBytesPerInterval`. Patch 1 uses `wBytesPerInterval`=20
as the size.
Patch 2 limits isobsize to 1..INT_MAX / USB_SS_ISO_MAX_BYTES_PER_INTERVAL.

Tested with an Elgato Facecam MK.2 (0fd9:00d7) on a CPU xHCI port,
q35 + qemu-xhci guest: with the series it delivers about 60 fps without
decode errors; the unpatched master delivers 0 frames.
The first stream after starting the guest loses some frames.

Still open:
ENOMEM ("Cannot allocate memory") with the default isobsize but streaming
recovers.
"Event dma ... not part of TD" in the guest kernel log. Cause is not known=
.

Partially addresses: https://gitlab.com/qemu-project/qemu/-/work_items/161=
3
The usb-redir issue is not fixed.

Thomas Schlieter (2):
  usb-host: Use companion descriptor size for SuperSpeed isochronous
    packets
  usb-host: check the isobsize property range

 hw/usb/host-libusb.c | 30 ++++++++++++++++++++++++++++++
 hw/usb/trace-events  |  1 +
 include/hw/usb/usb.h |  3 +++
 3 files changed, 34 insertions(+)


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
=2D-=20
2.56.1


