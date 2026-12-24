Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D746F606A33F
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 20:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=exdbaxr2yneergrqqnn3sten5y.protonmail2 header.b=zfkO5Jz5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgpZo-00007w-AC; Thu, 24 Dec 2026 15:38:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chieokure@proton.me>)
 id 1xgp1F-00047k-P4; Thu, 24 Dec 2026 15:02:33 -0500
Received: from mail-05.mail-europe.com ([85.9.206.169])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chieokure@proton.me>)
 id 1xgp1B-0000RV-Uo; Thu, 24 Dec 2026 15:02:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=exdbaxr2yneergrqqnn3sten5y.protonmail2; t=1798142541;
 x=1798401741; bh=9tRAWQzUNFRBh8NKapg1Apqtc/fpKpzyyCuoxB0D1NQ=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=zfkO5Jz5gPoK31clvaRFTrau8/nW29RZGTbVhuvsbMbcS/p/f1589darO/FU3Enns
 meATUFL+XCQwHfONSHknjtRGSfq83wHRrj6wWBtJX5mXGwdchDaODIR8YAyot6YPdp
 6okSzpgBBDDnwjLlhj6bSShp/pTKNs6+XLe2eEOzygSffAfUDdl9LF17m4kjQPT3jw
 yn4nqctqIEDH9EmxZHQbFrJGiA5xD97kv9volPVoD1ISlT80uXdn1BGxVTI807vTwL
 kyKNEGy+StGfvbt6lVwJGk8qXjDnHh71WeqLtBLy4HhF+d9dXGXWQvZ/mro9laIymg
 jorwrOB46dhIQ==
Date: Thu, 24 Dec 2026 20:02:17 +0000
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
From: chieokure <chieokure@proton.me>
Cc: "qemu-trivial@nongnu.org" <qemu-trivial@nongnu.org>
Subject: [PATCH] hw/display: advertise blob alignment to guest
Message-ID: <ZJ2ywxPE_FQURCLZL3PdY3CIh1a1AnH21KSE9-Gl7FkNQbg59BpKmw6JuS7bQLOMa-FvzdzRSP34z-sp2c2kMO7QrhMcjGM9deG7xaqcTlw=@proton.me>
Feedback-ID: 196864858:user:proton
X-Pm-Message-ID: e16208c8fc0a376b2d4810b126ba5032fdd1fc96
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary="b1=_cY2WKieDSnTCUXVzFyeEjMlGTl2HsyNNaZZefEO9c"
Received-SPF: pass client-ip=85.9.206.169; envelope-from=chieokure@proton.me;
 helo=mail-05.mail-europe.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:38:10 -0500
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--b1=_cY2WKieDSnTCUXVzFyeEjMlGTl2HsyNNaZZefEO9c
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64

TUFQX0ZJWEVEICh1c2VkIGJ5IHZlbnVzKSByZXF1aXJlcyBob3N0LXBhZ2UtYWxpZ25lZCBhZGRy
ZXNzZXMuIFZlbnVzIGFscmVhZHkgcmVzcGVjdHMgdGhpcyBhZHZlcnRpc2VkIHZhbHVlLCBzbyB0
aGlzIHBhdGNoIGZpeGVzIHZlbnVzIG9uID40ayBwYWdlIHNpemUgZGV2aWNlcy4KCmRpZmYgLS1n
aXQgYS9ody9kaXNwbGF5L3ZpcnRpby1ncHUtYmFzZS5jIGIvaHcvZGlzcGxheS92aXJ0aW8tZ3B1
LWJhc2UuYwppbmRleCAyNzBmYmFhLi5hYmNhYzMzIDEwMDY0NAotLS0gYS9ody9kaXNwbGF5L3Zp
cnRpby1ncHUtYmFzZS5jCisrKyBiL2h3L2Rpc3BsYXkvdmlydGlvLWdwdS1iYXNlLmMKQEAgLTI2
OSw2ICsyNjksNyBAQCB2aXJ0aW9fZ3B1X2Jhc2VfZ2V0X2ZlYXR1cmVzKFZpcnRJT0RldmljZSAq
dmRldiwgdWludDY0X3QgZmVhdHVyZXMsCn0KaWYgKHZpcnRpb19ncHVfYmxvYl9lbmFibGVkKGct
PmNvbmYpKSB7CmZlYXR1cmVzIHw9ICgxIDw8IFZJUlRJT19HUFVfRl9SRVNPVVJDRV9CTE9CKTsK
KyBmZWF0dXJlcyB8PSAoMSA8PCBWSVJUSU9fR1BVX0ZfQkxPQl9BTElHTk1FTlQpOwp9CmlmICh2
aXJ0aW9fZ3B1X2NvbnRleHRfaW5pdF9lbmFibGVkKGctPmNvbmYpKSB7CmZlYXR1cmVzIHw9ICgx
IDw8IFZJUlRJT19HUFVfRl9DT05URVhUX0lOSVQpOwpkaWZmIC0tZ2l0IGEvaHcvZGlzcGxheS92
aXJ0aW8tZ3B1LmMgYi9ody9kaXNwbGF5L3ZpcnRpby1ncHUuYwppbmRleCBkMjQ4ZTUwLi5jZTI2
MGU4IDEwMDY0NAotLS0gYS9ody9kaXNwbGF5L3ZpcnRpby1ncHUuYworKysgYi9ody9kaXNwbGF5
L3ZpcnRpby1ncHUuYwpAQCAtMTc4NSw2ICsxNzg1LDkgQEAgdm9pZCB2aXJ0aW9fZ3B1X2Rldmlj
ZV9yZWFsaXplKERldmljZVN0YXRlICpxZGV2LCBFcnJvciAqKmVycnApCiNlbmRpZgp9CgorIGct
PnBhcmVudF9vYmoudmlydGlvX2NvbmZpZy5ibG9iX2FsaWdubWVudCA9CisgY3B1X3RvX2xlMzIo
cWVtdV9yZWFsX2hvc3RfcGFnZV9zaXplKCkpOworCmlmICghdmlydGlvX2dwdV9iYXNlX2Rldmlj
ZV9yZWFsaXplKHFkZXYsCnZpcnRpb19ncHVfaGFuZGxlX2N0cmxfY2IsCnZpcnRpb19ncHVfaGFu
ZGxlX2N1cnNvcl9jYiw=

--b1=_cY2WKieDSnTCUXVzFyeEjMlGTl2HsyNNaZZefEO9c
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE0
cHg7IGNvbG9yOiByZ2IoMCwgMCwgMCk7IGJhY2tncm91bmQtY29sb3I6IHJnYigyNTUsIDI1NSwg
MjU1KTsiPjxzcGFuPk1BUF9GSVhFRCAodXNlZCBieSB2ZW51cykgcmVxdWlyZXMgaG9zdC1wYWdl
LWFsaWduZWQgYWRkcmVzc2VzLiBWZW51cyBhbHJlYWR5IHJlc3BlY3RzIHRoaXMgYWR2ZXJ0aXNl
ZCB2YWx1ZSwgc28gdGhpcyBwYXRjaCBmaXhlcyB2ZW51cyBvbiAmZ3Q7NGsgcGFnZSBzaXplIGRl
dmljZXMuPC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+PGJyPjwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFu
PmRpZmYgLS1naXQgYS9ody9kaXNwbGF5L3ZpcnRpby1ncHUtYmFzZS5jIGIvaHcvZGlzcGxheS92
aXJ0aW8tZ3B1LWJhc2UuYzwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuPmluZGV4IDI3MGZiYWEuLmFi
Y2FjMzMgMTAwNjQ0PC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+LS0tIGEvaHcvZGlzcGxheS92aXJ0
aW8tZ3B1LWJhc2UuYzwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuPisrKyBiL2h3L2Rpc3BsYXkvdmly
dGlvLWdwdS1iYXNlLmM8L3NwYW4+PC9kaXY+PGRpdj48c3Bhbj5AQCAtMjY5LDYgKzI2OSw3IEBA
IHZpcnRpb19ncHVfYmFzZV9nZXRfZmVhdHVyZXMoVmlydElPRGV2aWNlICp2ZGV2LCB1aW50NjRf
dCBmZWF0dXJlcyw8L3NwYW4+PC9kaXY+PGRpdj48c3Bhbj4mbmJzcDsgJm5ic3A7ICZuYnNwO308
L3NwYW4+PC9kaXY+PGRpdj48c3Bhbj4mbmJzcDsgJm5ic3A7ICZuYnNwO2lmICh2aXJ0aW9fZ3B1
X2Jsb2JfZW5hYmxlZChnLSZndDtjb25mKSkgezwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuPiZuYnNw
OyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDtmZWF0dXJlcyB8PSAoMSAmbHQ7Jmx0OyBWSVJU
SU9fR1BVX0ZfUkVTT1VSQ0VfQkxPQik7PC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+KyAmbmJzcDsg
Jm5ic3A7ICZuYnNwOyAmbmJzcDtmZWF0dXJlcyB8PSAoMSAmbHQ7Jmx0OyBWSVJUSU9fR1BVX0Zf
QkxPQl9BTElHTk1FTlQpOzwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuPiZuYnNwOyAmbmJzcDsgJm5i
c3A7fTwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuPiZuYnNwOyAmbmJzcDsgJm5ic3A7aWYgKHZpcnRp
b19ncHVfY29udGV4dF9pbml0X2VuYWJsZWQoZy0mZ3Q7Y29uZikpIHs8L3NwYW4+PC9kaXY+PGRp
dj48c3Bhbj4mbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ZmVhdHVyZXMgfD0gKDEg
Jmx0OyZsdDsgVklSVElPX0dQVV9GX0NPTlRFWFRfSU5JVCk7PC9zcGFuPjwvZGl2PjxkaXY+PHNw
YW4+ZGlmZiAtLWdpdCBhL2h3L2Rpc3BsYXkvdmlydGlvLWdwdS5jIGIvaHcvZGlzcGxheS92aXJ0
aW8tZ3B1LmM8L3NwYW4+PC9kaXY+PGRpdj48c3Bhbj5pbmRleCBkMjQ4ZTUwLi5jZTI2MGU4IDEw
MDY0NDwvc3Bhbj48L2Rpdj48ZGl2PjxzcGFuPi0tLSBhL2h3L2Rpc3BsYXkvdmlydGlvLWdwdS5j
PC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+KysrIGIvaHcvZGlzcGxheS92aXJ0aW8tZ3B1LmM8L3Nw
YW4+PC9kaXY+PGRpdj48c3Bhbj5AQCAtMTc4NSw2ICsxNzg1LDkgQEAgdm9pZCB2aXJ0aW9fZ3B1
X2RldmljZV9yZWFsaXplKERldmljZVN0YXRlICpxZGV2LCBFcnJvciAqKmVycnApPC9zcGFuPjwv
ZGl2PjxkaXY+PHNwYW4+Jm5ic3A7I2VuZGlmPC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+Jm5ic3A7
ICZuYnNwOyAmbmJzcDt9PC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+Jm5ic3A7PC9zcGFuPjwvZGl2
PjxkaXY+PHNwYW4+KyAmbmJzcDsgJm5ic3A7Zy0mZ3Q7cGFyZW50X29iai52aXJ0aW9fY29uZmln
LmJsb2JfYWxpZ25tZW50ID08L3NwYW4+PC9kaXY+PGRpdj48c3Bhbj4rICZuYnNwOyAmbmJzcDsg
Jm5ic3A7ICZuYnNwO2NwdV90b19sZTMyKHFlbXVfcmVhbF9ob3N0X3BhZ2Vfc2l6ZSgpKTs8L3Nw
YW4+PC9kaXY+PGRpdj48c3Bhbj4rPC9zcGFuPjwvZGl2PjxkaXY+PHNwYW4+Jm5ic3A7ICZuYnNw
OyAmbmJzcDtpZiAoIXZpcnRpb19ncHVfYmFzZV9kZXZpY2VfcmVhbGl6ZShxZGV2LDwvc3Bhbj48
L2Rpdj48ZGl2PjxzcGFuPiZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7
ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsg
Jm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7dmlydGlvX2dw
dV9oYW5kbGVfY3RybF9jYiw8L3NwYW4+PC9kaXY+PGRpdj48c3Bhbj4mbmJzcDsgJm5ic3A7ICZu
YnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5i
c3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJz
cDsgJm5ic3A7ICZuYnNwO3ZpcnRpb19ncHVfaGFuZGxlX2N1cnNvcl9jYiw8L3NwYW4+PC9kaXY+
PHNwYW4+PC9zcGFuPg==


--b1=_cY2WKieDSnTCUXVzFyeEjMlGTl2HsyNNaZZefEO9c--


