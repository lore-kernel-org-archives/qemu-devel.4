Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4218F606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=gh.thomschlie@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=E1vZOOHN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg8O4-0006xc-Sj; Tue, 22 Dec 2026 17:31:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gh.thomschlie@gmx.de>)
 id 1xg71e-0006uG-Rg
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:04:02 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gh.thomschlie@gmx.de>)
 id 1xg71d-0003yx-36
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:04:02 -0500
DKIM2-Signature: i=1; m=1; t=1797973439; mf=PGdoLnRob21zY2hsaWVAZ214LmRlPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:i8CznnLgBMv3Mut6AxkNzOuW451A
 OfpkLSOlKNzO7w/05B8fBreK6uNwBToj9zvkkr7r0kpw0VLdAux0OY6FFJP0n0WAAsD0kb6Z/e8
 j1GppejKbnkZHZQFjxsmqM7ZVybxoZnCWkACSsF1MnSb6cZzau/xJhxv1WJVR+XtfASJ7brmIj4
 ADUNFazQYXIatS29xOi0cmDwSHiWdJyoCyJbSSiri98gXV05SF7bg7Rpb117D5j+2st6RYm6PSc
 dGigKtDZKs25c0wgzcWpB88uOUpA3osFUYTn90ROqZI5KtSDnju2anOYCsqsgNzBamH8Njt2HJm
 Gi27evdqGVtu4w==;
Message-Instance: m=1; h=sha256: iCxuCalh3ujzyAeCC6+pnTU4eS/6GDcAycG2JWU5ajA=:
 hJB9XU+snYB/zL8YTxBh7DbSx9ZB37JYY4ccB0VbZbc=, sha512:
 QeoUB4fucpw5JcgG+AmKqVkawPq8vqW/PFRXSPclv6ZTH2y0p8KKJsllQP2ee+c8M8gID4/4uCv3N0ZX25yqCQ==:
 5Dx0rA/vPJvXRRh8nOacLqeKPULgepxKSEhgyHsfGOY8vN2OFrkuUiwR9YXF/emMAOrAZ0XUp0HsH4JfxZfW2A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797973435; x=1798578235; i=gh.thomschlie@gmx.de;
 bh=5Iy+s8WXcPP6ATz5xcRbZhVQTs77srLBWW/Q2DTMfII=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=E1vZOOHNaa58rtAoRs9ohmSUSJpVmL1UTGeM+1R7SdtlPkEjMfb3rqC/NrVQgLCj
 oHrdPBcedCJtNMJ+vJak+gjPkB2rt2ymo74Lcmw2Buk3BQX4fFfFKXCVD19J4pMx3
 yMQoeEnqTzN+LEwA0viZyI8OxRX6eRjaPuy5A01k+HVzjc+eMPL1dQyvebjwKoTH0
 5tm0ofhg/0fquqLlsLSjkQUukPUPbGoN8uD8M1bwVFHMb5LxpgAnLORoclTAVeKGg
 fG+qCwtrKLTzGK1Ppo8OP2bgl9IIdKv6iJppAiqcVvEKZgM3TZkAr5FXyaPHDvdxi
 8Toy0nYltRemLK7A5w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M72sJ-1xj9xE1JOB-00FUwa; Tue, 22
 Dec 2026 22:03:55 +0100
From: Thomas Schlieter <gh.thomschlie@gmx.de>
To: qemu-devel@nongnu.org
Cc: thuth@redhat.com,
	philmd@oss.qualcomm.com
Subject: [PATCH 2/2] usb-host: check the isobsize property range
Date: Tue, 22 Dec 2026 22:03:40 +0100
Message-ID: <20261222210340.2951606-3-gh.thomschlie@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222210340.2951606-1-gh.thomschlie@gmx.de>
References: <20261222210340.2951606-1-gh.thomschlie@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HQ2HR4N7deXWWg+GF//AGJgCua8XMjJ3CtNWbDtIHOD9uzYKkjx
 NNrRncvgZw/yqDtmDEP1niHljZlOU0ZqQ+rANx3fSFZ2XfY2ICdDKKon3B36ITxPaHDyYVv
 3PbUNcglXqm/oEsnSsiedpeEUIvmHceEhLeDCGYPvr1D1fsVrWMscPTxl9Gw6yMhCDloWPw
 63nZ0lPJHvjqmEZbfnvjg==
UI-OutboundReport: notjunk:1;M01:P0:qMU8XSJR8UQ=;WPywEPdpOFQUthjZKzjCgxV1MEm
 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
 0OOvMJmlCIt59XXioyzqowTW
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
X-Mailman-Approved-At: Tue, 22 Dec 2026 17:30:33 -0500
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

usb_host_iso_alloc() sizes each libusb transfer as max_packet_size *
isobsize in int.  With SuperSpeed isochronous endpoints sized per service
interval, max_packet_size reaches up to 49152 bytes, so isobsize above
43690 overflows.

Refuse isobsize outside 1..INT_MAX / USB_SS_ISO_MAX_BYTES_PER_INTERVAL
when the device is realized, like the other property checks there.

AI-used-for: code (example of the overflow check)
Signed-off-by: Thomas Schlieter <gh.thomschlie@gmx.de>
=2D--
 hw/usb/host-libusb.c | 7 +++++++
 include/hw/usb/usb.h | 1 +
 2 files changed, 8 insertions(+)

diff --git a/hw/usb/host-libusb.c b/hw/usb/host-libusb.c
index 058239f128..9077cc15ba 100644
=2D-- a/hw/usb/host-libusb.c
+++ b/hw/usb/host-libusb.c
@@ -1222,6 +1222,8 @@ static libusb_device *usb_host_find_ref(int bus, int=
 addr)
     return ret;
 }
=20
+#define USB_HOST_ISO_MAX_FRAMES (INT_MAX / USB_SS_ISO_MAX_BYTES_PER_INTER=
VAL)
+
 static void usb_host_realize(USBDevice *udev, Error **errp)
 {
     USBHostDevice *s =3D USB_HOST_DEVICE(udev);
@@ -1244,6 +1246,11 @@ static void usb_host_realize(USBDevice *udev, Error=
 **errp)
         error_setg(errp, "hostaddr out of range");
         return;
     }
+    if (s->iso_urb_frames < 1 || s->iso_urb_frames > USB_HOST_ISO_MAX_FRA=
MES) {
+        error_setg(errp, "isobsize out of range (1-%d)",
+                   USB_HOST_ISO_MAX_FRAMES);
+        return;
+    }
=20
     loglevel =3D s->loglevel;
     udev->flags |=3D (1 << USB_DEV_FLAG_IS_HOST);
diff --git a/include/hw/usb/usb.h b/include/hw/usb/usb.h
index 9c3d8e9c86..6acf6f8a83 100644
=2D-- a/include/hw/usb/usb.h
+++ b/include/hw/usb/usb.h
@@ -170,6 +170,7 @@
 #define USB_CFG_ATT_BATTERY          (1 << 4)
=20
 #define USB_SS_EP_COMP_SSP_ISOC      (1 << 7)
+#define USB_SS_ISO_MAX_BYTES_PER_INTERVAL  (1024 * 16 * 3)
=20
 #define USB_ENDPOINT_XFER_CONTROL       0
 #define USB_ENDPOINT_XFER_ISOC          1
=2D-=20
2.56.1


