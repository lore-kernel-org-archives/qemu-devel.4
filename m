Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E64B606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gYxSL6Ng
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgWtw-0000gm-HQ; Wed, 23 Dec 2026 19:41:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgWtu-0000gX-T1
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 19:41:46 -0500
Received: from out203-205-221-190.mail.qq.com ([203.205.221.190])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xgWtq-0006Z8-02
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 19:41:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798072892;
 bh=CK5AoIibtMnaeD19tiI9CLlYvkwfUL6DLD0xpg9pnaY=;
 h=From:To:Cc:Subject:Date;
 b=gYxSL6NgDtk1SnSqDPKoTr5xlKF9CXdrB8Qc7QMeSovQ1e6Y01FLMw7OugwKd5e+/
 TIPUg0ktlQ+/ko8W9+63gUAu0lHVDkYVynmPFktxH5isuS4v5euvByaWFrmxac9hSW
 RtNMEsooA3eIzEkLH/2TmtADWI+9RaDfQA/PoTbY=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-XMAILINFO: NM1FrV7V9C/2OoZ9Q7mZYLALKdiamV81BiBM4z9HSSZ4rBLUg3sc8Em+tROCDh
 z+zCNIpelQNovnJD+A7+agvUasVqPqpdMIlvTyuXrPz6xchA4XdLCzJQ3Kqbd5yIWjNs0lXkWHUox
 jlYG36jvPtsqqAh5NrfsjAgQuIy73jae46qbVxEIvDW1hY/lwRZISN0JzSYiNjTJd3b+uDgHdOvjM
 e8VXS2AD+CL0tgvGFdwaOSQMMBtasQufwvekSCPHA/3UTcr+znyEZnFFLnt0pAsXphQ6FDg2lFFZl
 NSXjFHcXJPywDgTdm5x5nD8bC24/Wp7y9JLtzX+68XEwW817ZNHVVy0ZFj//03ZXaFNkMlPAXINgr
 ljpROdVNrc5NajFbYhsNkgdMNmJOYfAbif1rBTmNQOnZuL+jnmNhr3K07DLQjAE8EaQnNuiKorEoB
 hHw2VLktmJHw6P0i4BANEVh4zsGEaorX5pamTBGWKiB+Yj/i9xrJfNwk4sPVll5yiZAgfpvmcVIgH
 rPkBnZjZV6/ocSC299VrWWQdL56dvcbfhGunIqJCZ/XkBvD2BqVIMjv1A0lbiHU/5FETdIqaSl+/K
 jnwPo36PlpLcy98XJPKGmwV2Zk/IwW7Lw1fY/yqxy2gKfjVAff5+FTsEyq+424szgI/NLu3ipESmg
 AqIaDPddZAAPR03KOLXrBp7S6DsLQQqjTkdYu+Gg/yRyUSeVPECrLlWz1lcG0EIg/Xc0UGZWY40V8
 nmm7rWckaJI2PpWO/T3xwKOf63FnyvMS9rWqACNXv/7cdkbQ1VZ4TsiuMf404WegIY3D7cdDlLrlP
 1no577rh7wZJIIjEdxp81/WOjmvMpbn/p++SZE9lhuUmVDatA2VE7PQBLca5TtefdcuydSHWp5g7k
 HLB+Okc5DahkqL8ma5Edq2nxMHJXNrT+T41gSA17vNoEo9AMAdMqHJAn3+V125slAyO0D0rtYEbld
 Mbhtit9XkBljdbh7WfKnfdYA5KrLgNDgc4XEpUqKsX83sctHtsbdieau9eRyq5SjGYa6rO2XvzDHV
 1AkW31m1trURf0VgqmqXAGzDmF00C48tStgBszLvdV1I+vueDeobCs1eLqNiiN9/lt+jrilcDEAD1
 ib0=
From: "=?utf-8?B?cXVpbnRpbi5rb25n?=" <quintin.kong@foxmail.com>
To: "=?utf-8?B?cWVtdS1kZXZlbA==?=" <qemu-devel@nongnu.org>
Cc: "=?utf-8?B?cWVtdS1yaXNjdg==?=" <qemu-riscv@nongnu.org>
Subject: [PATCH] target/riscv: Check source register overlap for vcompress.vm
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Wed, 23 Dec 2026 19:41:30 -0500
X-Priority: 3
Message-ID: <tencent_53041A95DEBAD523CDA18E17E721C1F97307@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
X-QQ-mid: xmseza59-0t1798072890tmcf7mulb
Received-SPF: pass client-ip=203.205.221.190;
 envelope-from=quintin.kong@foxmail.com; helo=out203-205-221-190.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_EXCESS_BASE64=0.001, HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_EXCESS_BASE64,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CnZjb21wcmVzc192bV9jaGVjaygpIGNoZWNrcyB3aGV0aGVyIHRoZSBkZXN0aW5hdGlvbiBv
dmVybGFwcyBlaXRoZXIgc291cmNlIG9wZXJhbmQsIGJ1dCBtaXNzZXMgdGhlIG92ZXJsYXAg
YmV0d2VlbiB0aGUgc291cmNlIHZlY3RvciByZWdpc3RlciBncm91cCBhbmQgdGhlIHNvdXJj
ZSBtYXNrIHJlZ2lzdGVyLgoKVGhlIFJWViBzcGVjaWZpY2F0aW9uIHJlc2VydmVzIGVuY29k
aW5ncyB0aGF0IHJlYWQgdGhlIHNhbWUgdmVjdG9yIHJlZ2lzdGVyIHdpdGggZGlmZmVyZW50
IEVFV3MuIEFsdGhvdWdoIHRoZSBzcGVjaWZpY2F0aW9uIGRvZXMgbm90CnJlcXVpcmUgYW4g
ZXhjZXB0aW9uLCBRRU1VIGFscmVhZHkgcmVqZWN0cyBzdWNoIGVuY29kaW5ncyBmb3Igb3Ro
ZXIgUlZWIGluc3RydWN0aW9ucy4KCkFkZCB0aGUgbWlzc2luZyBzb3VyY2Ugb3ZlcmxhcCBj
aGVjayB0byBtYWtlIHZjb21wcmVzcy52bSBjb25zaXN0ZW50IHdpdGggb3RoZXIgUlZWIGlu
c3RydWN0aW9ucy4KClJlc29sdmVzOiBodHRwczovL2dpdGxhYi5jb20vcWVtdS1wcm9qZWN0
L3FlbXUvLS9pc3N1ZXMvNTI0OQpBSS11c2VkLWZvcjogUGFydGlhbCBjb2RlIGFuZCB0ZXN0
aW5nLgpTaWduZWQtb2ZmLWJ5OiBRdWludGluIEtvbmcgPHF1aW50aW4ua29uZ0Bmb3htYWls
LmNvbT4KCi0tLQoKdGFyZ2V0L3Jpc2N2L3RjZy9pbnNuX3RyYW5zL3RyYW5zX3J2di5jLmlu
YyB8IDEgKwoxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKZGlmZiAtLWdpdCBhL3Rh
cmdldC9yaXNjdi90Y2cvaW5zbl90cmFucy90cmFuc19ydnYuYy5pbmMgYi90YXJnZXQvcmlz
Y3YvdGNnL2luc25fdHJhbnMvdHJhbnNfcnZ2LmMuaW5jCmluZGV4IDk4NTczNDkuLmRmZmZh
MzMgMTAwNjQ0Ci0tLSBhL3RhcmdldC9yaXNjdi90Y2cvaW5zbl90cmFucy90cmFuc19ydnYu
Yy5pbmMKKysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9pbnNuX3RyYW5zL3RyYW5zX3J2di5jLmlu
YwpAQCAtMzk3Myw2ICszOTczLDcgQEAgc3RhdGljIGJvb2wgdmNvbXByZXNzX3ZtX2NoZWNr
KERpc2FzQ29udGV4dCAqcywgYXJnX3IgKmEpCiAgICAgICAgICAgIHJlcXVpcmVfYWxpZ24o
YS0+cnMyLCBzLT5sbXVsKSAmJgogICAgICAgICAgICAoYS0+cmQgIT0gYS0+cnMyKSAmJgog
ICAgICAgICAgICAhaXNfb3ZlcmxhcHBlZChhLT5yZCwgMSA8PCBNQVgocy0+bG11bCwgMCks
IGEtPnJzMSwgMSkgJiYKKyAgICAgICAgICAgIWlzX292ZXJsYXBwZWQoYS0+cnMyLCAxIDw8
IE1BWChzLT5sbXVsLCAwKSwgYS0+cnMxLCAxKSAmJgogICAgICAgICAgICBzLT52c3RhcnRf
ZXFfemVybzsKIH0KIAo=


