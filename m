Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411EB606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=gh.thomschlie@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GtHKeNXM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg8OC-0007Hf-Gm; Tue, 22 Dec 2026 17:31:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gh.thomschlie@gmx.de>)
 id 1xg71f-0006uT-9B
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:04:03 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gh.thomschlie@gmx.de>)
 id 1xg71d-0003yv-9A
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:04:03 -0500
DKIM2-Signature: i=1; m=1; t=1797973439; mf=PGdoLnRob21zY2hsaWVAZ214LmRlPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:d1wUYoMg7AK+N/2ycy4aOKRxZJI4
 Xbenanz1mj1Cz+cZqaEYNP8VpiwSV0HkxjMTu1X2D8n3kZ9pobsF9kx+YfYQfb7OtwTZMJCf7xb
 bzqF+suZFV+ssg3KiZt6Pv/BQ+trw8QvTUJOSK6uDHFQ0LoiAqF15iGdIAbwE7/n0fjfUD8LbEj
 6NyfZ1ZO66egixrWt/2/ZDN1RKe7kObiRc6TdsIJ/lbji8W207zeMuM4ycLApxqtRCgLaejapP4
 BT6ZAURP1CBGEO9nzN6INMY0o/dlYS8JXEJTm9obmAkdXJs/dE+Niu/D9c3nwtMudLOCCe05UYe
 QS1DazxLOM/nDQ==;
Message-Instance: m=1; h=sha256: FnliY4qkRA2TACq0yd8oLbo8CLofkO2NTQHElmDp/JI=:
 CjLEBLYOt/uL9Y1HL5ak0QPpfcy39vG3OFoW0SFlNOU=, sha512:
 X9RqrzpgQnaBoQqJHvIQJiuiHTsuvY66rcsYYhn5yYIihMQglDsJUzpQFnxNY3yEgHAWz4g0XduS9jdNxNyNDg==:
 qQ0rZJP5vpq7hlI9h9sTQEamTrw6shofB3rLRw1wrSOh1BpJNcUvqYcxfKpyLgtmNKPVcUMubdtpGHnmpPXElw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797973435; x=1798578235; i=gh.thomschlie@gmx.de;
 bh=qSz+VtYARu0DlroGTMg75zDrKA6DM+NEKHFJc54gxfc=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=GtHKeNXMpcriPt7wQrbGeXUJ2fHKrPZwK/5A2E9ONCfFNeSlINaaVKwdm+xtSHlm
 zYROs2TvCcd9O153BzqcB3YRnBCbjU42r831FAjDS835c4efa4BmcnMOTYAF0qO1r
 y0pleqR8Glk+dlmp7+VtGDU752I7AVbLqZoOGSXWuDUFBwds9vGBKdVS4xfSRYxYS
 iKeFX9MOIe0Vxp63js3VigwBaWZcxHaT71uGHATBuYseYOnYrRob5jvL/K6Sle+kV
 OSNTpDRKiPC8lfU9nNX1rDGL+Qgbb4uOBCK6f90nwsjOlX3CgqI/ge+i7kBeTBT4F
 g0jx8AemYqkNoxX6GA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MatVb-1yChsn2fOd-00lVq8; Tue, 22
 Dec 2026 22:03:54 +0100
From: Thomas Schlieter <gh.thomschlie@gmx.de>
To: qemu-devel@nongnu.org
Cc: thuth@redhat.com,
	philmd@oss.qualcomm.com
Subject: [PATCH 1/2] usb-host: Use companion descriptor size for SuperSpeed
 isochronous packets
Date: Tue, 22 Dec 2026 22:03:39 +0100
Message-ID: <20261222210340.2951606-2-gh.thomschlie@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222210340.2951606-1-gh.thomschlie@gmx.de>
References: <20261222210340.2951606-1-gh.thomschlie@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:B+y+zyydHcB/4ArQ0pQYXx1xjiRtIukezb3dLmBgaRkFbAdtI26
 s+DMvLKH/zYTU0tIk6yhJ/qkMMCZaFLSExHlKXncsya1+heo/VjJyJ38ez6tTKFWFrf/ITd
 QQx2PG3WexqWiRptM+zqb1eJPPZRnEW+j/ueSKGAPbKCPyHzXRcNikYby2v/0zUNNLxAEJ4
 7GsdPAeKgmUsUNy144QgA==
UI-OutboundReport: notjunk:1;M01:P0:xlmN4hq1cRk=;BzCjJhbSYdBMyX/QAjR1IFc5Iwp
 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
 LPNhym
Received-SPF: pass client-ip=212.227.17.20; envelope-from=gh.thomschlie@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 17:30:36 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

usb_host_ep_update() determines `max_packet_size` from `wMaxPacketSize`
only. host-libusb transmits one libusb isochronous  packet per service
interval (one per USBPacket from the host controller). The host then
requests 1024 bytes per interval, while the device sends up to
wMaxPacketSize * (bMaxBurst + 1) * (Mult + 1) in burst mode: The guest
receives error buffers, and USB 3.0 webcams reset after a few seconds.
For USB 3.x (Super Speed) the burst information is in an extra descriptor
SuperSpeed Endpoint Companion Descriptor and contains fields like
`bMaxBurst` and wBytesPerInterval.

Read the SuperSpeed endpoint companion for isochronous endpoints and
use its `wBytesPerInterval`. This is exactly the value that Linux
sets as the endpoint's "Max ESIT Payload"
(usb_endpoint_max_periodic_payload() in drivers/usb/core/usb.c [1]).
libusb passes the raw descriptor, so the same validity checks that Linux
performs during parsing  (drivers/usb/core/config.c [2]) should be
applied: The packet size is limited to 1024 ([4] 9.6.6), bMaxBurst to 15
and Mult to 3 ([4] 9.6.7).
xHCI 4.14.2 [3] defines the payload as wBytesPerInterval, here
wBytesPerInterval is limited to packet size =C3=97 burst =C3=97 mult.
A device cannot therefore exceed 49152 bytes=E2=80=94the SuperSpeed maximu=
m per
interval.

If the companion descriptor sets bit 7 of bmAttributes,
wBytesPerInterval must be 1 there (9.6.7 [4]) and the real size is in
the next descriptor (9.6.8 [4]).
QEMU presents SuperSpeedPlus devices to the guest as SuperSpeed (Gen 1),
and a Gen 1 guest also uses `wBytesPerInterval` (same Linux function)
for these, so such payloads cannot be scheduled; these endpoints retain
the old size.

Tested with an Elgato Facecam MK.2 (0fd9:00d7) on a CPU xHCI port,
q35 + qemu-xhci guest: MJPEG/YUYV 1080p60 and NV12 540p60 at full rate.
The first run lost some frames. There were no decode errors.
The unpatched master delivers 0 frames. Transfers of about 1 MB can
fail at first with ENOMEM; isobsize=3D8 showed no such errors in two
starts.

[1] https://github.com/torvalds/linux/blob/1e61db4fe7c3/drivers/usb/core/u=
sb.c#L1126
[2] https://github.com/torvalds/linux/blob/1e61db4fe7c3/drivers/usb/core/c=
onfig.c#L140
[3] xHCI 1.2: Dated May 2019.
[4] USB-3.2-Revision-1.1

Partially addresses: https://gitlab.com/qemu-project/qemu/-/work_items/161=
3
The usb-redir issue is not fixed.

Signed-off-by: Thomas Schlieter <gh.thomschlie@gmx.de>
=2D--
 hw/usb/host-libusb.c | 23 +++++++++++++++++++++++
 hw/usb/trace-events  |  1 +
 include/hw/usb/usb.h |  2 ++
 3 files changed, 26 insertions(+)

diff --git a/hw/usb/host-libusb.c b/hw/usb/host-libusb.c
index 845510d000..058239f128 100644
=2D-- a/hw/usb/host-libusb.c
+++ b/hw/usb/host-libusb.c
@@ -949,6 +949,29 @@ static void usb_host_ep_update(USBHostDevice *s)
                                        endp_ss_comp->bmAttributes);
                 libusb_free_ss_endpoint_companion_descriptor(endp_ss_comp=
);
             }
+            if (type =3D=3D LIBUSB_TRANSFER_TYPE_ISOCHRONOUS &&
+                    udev->speed =3D=3D USB_SPEED_SUPER &&
+                    libusb_get_ss_endpoint_companion_descriptor(ctx, endp=
,
+                        &endp_ss_comp) =3D=3D LIBUSB_SUCCESS) {
+                int maxp =3D MIN(endp->wMaxPacketSize & 0x7ff, 1024);
+                int burst =3D MIN(endp_ss_comp->bMaxBurst, 15) + 1;
+                int mult =3D MIN((endp_ss_comp->bmAttributes & 0x3) + 1, =
3);
+                int max_tx =3D maxp * burst * mult;
+                int size =3D endp_ss_comp->wBytesPerInterval;
+
+                if (endp_ss_comp->bmAttributes & USB_SS_EP_COMP_SSP_ISOC)=
 {
+                    trace_usb_host_parse_error(s->bus_num, s->addr,
+                        "SuperSpeedPlus isoc companion not supported");
+                } else {
+                    if (size > max_tx) {
+                        size =3D max_tx;
+                    }
+                    trace_usb_host_parse_ss_iso(s->bus_num, s->addr, ep,
+                                                burst, mult, size);
+                    usb_ep_get(udev, pid, ep)->max_packet_size =3D size;
+                }
+                libusb_free_ss_endpoint_companion_descriptor(endp_ss_comp=
);
+            }
 #endif
         }
     }
diff --git a/hw/usb/trace-events b/hw/usb/trace-events
index 15f2d27dbf..e0b71c1b02 100644
=2D-- a/hw/usb/trace-events
+++ b/hw/usb/trace-events
@@ -348,6 +348,7 @@ usb_host_auto_scan_disabled(void)
 usb_host_parse_config(int bus, int addr, int value, int active) "dev %d:%=
d, value %d, active %d"
 usb_host_parse_interface(int bus, int addr, int num, int alt, int active)=
 "dev %d:%d, num %d, alt %d, active %d"
 usb_host_parse_endpoint(int bus, int addr, int ep, const char *dir, const=
 char *type, int active) "dev %d:%d, ep %d, %s, %s, active %d"
+usb_host_parse_ss_iso(int bus, int addr, int ep, int burst, int mult, int=
 size) "dev %d:%d, ep %d, burst %d, mult %d, bytes per interval %d"
 usb_host_parse_error(int bus, int addr, const char *errmsg) "dev %d:%d, m=
sg %s"
 usb_host_remote_wakeup_removed(int bus, int addr) "dev %d:%d"
=20
diff --git a/include/hw/usb/usb.h b/include/hw/usb/usb.h
index cbd4711933..9c3d8e9c86 100644
=2D-- a/include/hw/usb/usb.h
+++ b/include/hw/usb/usb.h
@@ -169,6 +169,8 @@
 #define USB_CFG_ATT_WAKEUP           (1 << 5)
 #define USB_CFG_ATT_BATTERY          (1 << 4)
=20
+#define USB_SS_EP_COMP_SSP_ISOC      (1 << 7)
+
 #define USB_ENDPOINT_XFER_CONTROL       0
 #define USB_ENDPOINT_XFER_ISOC          1
 #define USB_ENDPOINT_XFER_BULK          2
=2D-=20
2.56.1


