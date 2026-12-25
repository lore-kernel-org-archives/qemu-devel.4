Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F81606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 00:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1grrYzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuzMFP7Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgtbp-0004Jr-3u; Thu, 24 Dec 2026 19:56:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xgtbc-0004Fb-PT
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 19:56:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xgtbZ-0001j1-SM
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 19:56:24 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP0RHcn1641311
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:56:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=evLrHRYU4HHHy3zpSL7zAf
 2zzW92++bgbWlJCqzO8Eo=; b=L1grrYzTo3s8RXtqjVl3Otut8Z/c9toGA9967C
 Hy5jJZrozmhZ5BQnfzVUDqzOc5LMGsfT/C0TDyafrahK00r30vOVTxxbeuC6TzHu
 pQZMnb33ZrprdsD8H3fLRizZE3By07lwZebm4C0hMSi/DrPjFDX/S0DmVebeyhql
 ALFU65dksOu2escpiiFheXOQVAnkKfBvDlJcI7IqcVLC2sOx34S6Vimd3bgL8VuS
 SAZco27ygOqMKCuRMXZRm1H9QVB2YeCJ+si/9IAYPifW/g6QiCbnWNx0SuXL5c95
 ZBV4xx2SbCnD76EFvFDb/gkAXuTEIvPHl9N/8QrERvWE0xDg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfgr7d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:56:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38aa9241cf0so2063869eec.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 16:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798160178; x=1798764978; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=evLrHRYU4HHHy3zpSL7zAf2zzW92++bgbWlJCqzO8Eo=;
 b=EuzMFP7YrZkj6FMCGKludDkW2DVYHuzQT7b+zbqw1vZ6UTD8yKocepY0KNChg9XS8S
 AJVZq8qRZo4fWaxbDj/ecpa0/94M2CMGZ3IcOxKIJ8IGSB7OiAbV8ddpJKGbqiwio0ke
 yjKH5gS7kj9Z/yuDpnCQSpf5ZJRKRjPvIdrS5w07nmCXXZmUX7T5/kafdplDvzocn4t0
 FeTRXHGTHDzSRDzMYl8NmqFUkCk3MfD1oKUcBO7Gtadrxjz1tP4TmYPc7N1MDsg+ys6H
 ysLfaTYw7bVL4AnHRgYqQc0GlXDH8aFsiIQRvyIqK+NZZR53vnBQw3O/OYKasowqjHW8
 pU1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798160178; x=1798764978;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=evLrHRYU4HHHy3zpSL7zAf2zzW92++bgbWlJCqzO8Eo=;
 b=2syUnbHaFu5gDF8N3AMM2p2ftsyqvlb7kDNaGBpHEORpAyuFPslPBwodjJquEu+yy7
 dacwbcFGsp4ukrlxe1ivhdcpUHl0JIa2Fc/VrAl9W95lKHqP9EiYpvC2ND98Tck9tR+d
 mVvGhH3uZP0bTofMpTQBKx6qhVa7W2RrgR6miphMGfw+1VEnBlD94iIXChVxdMncuNlT
 z/2U+UwOpejLOrKmdCH75CYnZQ7cc9+64u69BkwMbdigyGShT7sp6J3mQgZ5jYosc7Yb
 47ILGDAjVV7L9vFf4I87Szi1sq07/TGZLj4h6GZ5nLkiLN225jEz9LpK3k3gZtyYN1Xc
 T1Zw==
X-Gm-Message-State: AB4q+uGDCEJOjqJllBBCnyhuSME5niJS5/BF0xUdmdszOL8cNFE03PSN
 RinN2Mrfbxp16/PLcGllohtzo+KmZIt1Dy+KDGWfUoNBm50J9PBcwm5rvdsQNdpR5vjN58r856j
 Zf2b/wZ0iuls4GUWwq+pIERu9+0btcYcZN193SDXkF4FFzH7m7fPG8yK7oHH7BMUzBg==
X-Gm-Gg: AZFdTZeG2l2nsvyMPP1dCSmaysuQw+23nPsY9HHeLDTz2h4Fm57WMLk8VUZFcZLVnRd
 +vsG81QXwAWcPj/oRql+JDyO/ztVPni0n8OvqXiNf3lLhz4dlQRiUhK9aZsA8zXfKtoVjPmGZ+Q
 vvAzUjBTNM1opspGH9xtLyWrGqkPi/wVPypNBrsKfGrgxKwFWWBtvcacouo7QbiAOftyI9I/m/9
 EY4+lv/stJc8FD7xRp+tF6XFAyLTGCD/mZJOfOheihF8OVp7zkBYoF/stLeyNoVmh+K4+bi1fzi
 mWZsS1kMZfOoTNXD4ZuhjCvIfIPOraAB9T5pwCDQZlBzlQdMteXi3X5HfxRiRNqlH7+BFIvxbD/
 bTKwoI88ys1JT2JAQedeG2ijB7B2OAvBvUPGCrZ1//9NXhAWZx8YE5Ghnd/mPj7P2EpE1pFzUqh
 ZavNSme+0FGTUG3mTnzXenKq/eH+K3a8m+
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id
 a92af1059eb24-1c9b581540fmr4197221c88.2.1798160177151; 
 Thu, 24 Dec 2026 16:56:17 -0800 (PST)
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id
 a92af1059eb24-1c9b581540fmr4197195c88.2.1798160176678; 
 Thu, 24 Dec 2026 16:56:16 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm54990182c88.5.2026.12.24.16.56.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 16:56:16 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>, Brian Cain <brian.cain@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 00/11] Hexagon: Add ADSP machines
Date: Thu, 24 Dec 2026 16:56:04 -0800
Message-Id: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMyBTYWx0ZWRfX7vncYR8BPl7x
 WULy08qiOIMF/IlH6Sda2Yuxo1v+3+5T3fgYPP/w6AygU6M+nAMqmnRSZn/cFknFxH7XhNs2CuD
 wiC3yb72Zu2Z18xzVu/Q8gC6rEd+th0=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2dbf32 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Db8Ao3yRJkZoul1_jh0A:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: SAzL6jF3An431JfAgKcqwkZkb9uDOPNd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMyBTYWx0ZWRfX+YYK3iTzpomb
 bDGxqpfGPxnd1rmzvtE6+vmA3xIAyKzuOFB5HzMQjJh4TTB4wCxcmQoFYr3bz/YvxGMk5iYpbqh
 jMF9Z5QX7UVojB9MTItf/vQR8/HLm503nnSJsd+EwiKDa8Q62L7yMVTz6YkCTUs/1Q58n8WKnXk
 12HiOAkSb3FFQKSuh03Opem3v0KLbooztpk6EpWA3+dmL707PhtmPPDkFmnmNkS/6MIitdqINs/
 QUBqUWh6izbDxepVzYOhvdTUjUpCpO/QGAL823PZSU0ENCpXyCCPcIfn7G2f9x/i00Cyt9dM2pG
 GIUb43QX6CpByzMtuWG/vrAc9vcQNoeqzfXdzfRtB8UgwHghHmH8fSzvdHu+hDy3IUwxfkyMvzZ
 /SgLswpwcHcj5SrHV62do1OsPUA8f5zV5KUPsI+lXP5CGbZ0e1qUtJx3wiUVcm+7KZNGkt4BXhz
 d/XsWGckVzuFPDrE5oQ==
X-Proofpoint-ORIG-GUID: SAzL6jF3An431JfAgKcqwkZkb9uDOPNd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250003
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U28gZmFyIHdlIGhhdmUgaGFkIENEU1AvTlNQcywgYnV0IG5vdyB3ZSdsbCBpbnRyb2R1Y2UgQURT
UCBtYWNoaW5lcy4gIEEKY291cGxlIG9mIHJlbGF0ZWQgZml4ZXMvZmVhdHVyZXMgY2FtZSBhbG9u
ZyBmb3IgdGhlIHJpZGUuICBXZSBoYWQgcHJldmlvdXNseQppbmNsdWRlZCBIVlggZW5hYmxlZCBh
cyBhIG5vbi1vcHRpb25hbCBjb3Byb2Nlc3NvciwgYnV0IG5vdCBhbGwgRFNQcyBjb21lCndpdGgg
SFZYLgoKQnJpYW4gQ2FpbiAoMTEpOgogIHRhcmdldC9oZXhhZ29uOiBkb24ndCB1c2UgSFZYIG9u
IGEgY29yZSB0aGF0IGhhcyBub25lCiAgaHcvbWlzYzogYWRkIHRoZSBRRFNQNlNTIHB1YmxpYyBj
b250cm9sIHJlZ2lzdGVycwogIGh3L21pc2M6IGFkZCB0aGUgUXVhbGNvbW0gVENTUgogIGh3L2hl
eGFnb246IGFkZCB0aGUgVENTUiB0byB0aGUgQ0RTUCBhbmQgTlNQIG1hY2hpbmVzCiAgaHcvaGV4
YWdvbjogYWRkIHRoZSBTQVIyMjMwUCBBRFNQIG1hY2hpbmUKICBody9taXNjOiBhZGQgdGhlIFFE
U1A2U1MgY2xvY2sgY29udHJvbGxlcgogIGh3L2hleGFnb246IGFkZCB0aGUgU0E4Nzk3IEFEU1Ax
IG1hY2hpbmUKICBody9oZXhhZ29uOiBhZGQgdGhlIFNNODk3NSBBRFNQIG1hY2hpbmUKICBody9o
ZXhhZ29uOiBhZGQgdGhlIFNNODk1MCBBRFNQIG1hY2hpbmUKICBody9oZXhhZ29uOiBwbGFjZSB0
aGUgVk0gYm9vdCBzdHViIHJlbGF0aXZlIHRvIEREUgogIGh3L2hleGFnb246IGFkZCB0aGUgQXJk
dWlubyBVTk8gUSBhdWRpbyBEU1AgbWFjaGluZQoKIE1BSU5UQUlORVJTICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAgNCArCiBkb2NzL3N5c3RlbS9oZXhhZ29uL2Jvb3QucnN0
ICAgICAgICAgICAgICAgICAgfCAgIDkgKy0KIGluY2x1ZGUvaHcvaGV4YWdvbi9oZXhhZ29uLmgg
ICAgICAgICAgICAgICAgICB8ICAgMyArCiBpbmNsdWRlL2h3L2hleGFnb24vcWNvbV9kc3AuaCAg
ICAgICAgICAgICAgICAgfCAgNjcgKysrKysKIGluY2x1ZGUvaHcvbWlzYy9xY29tLXFkc3A2c3Mt
Y2xrLmggICAgICAgICAgICB8ICAgNyArLQogaW5jbHVkZS9ody9taXNjL3Fjb20tcWRzcDZzcy1w
dWIuaCAgICAgICAgICAgIHwgIDIzICsrCiBpbmNsdWRlL2h3L21pc2MvcWNvbS10Y3NyLmggICAg
ICAgICAgICAgICAgICAgfCAgNTIgKysrKwogLi4uL21hY2hpbmVfY2ZnX2FyZHVpbm9fdW5vX3Ff
YWRzcC5oLmluYyAgICAgIHwgIDMzICsrKwogaHcvaGV4YWdvbi9tYWNoaW5lX2NmZ19zYTg3OTdf
YWRzcDEuaC5pbmMgICAgIHwgIDUzICsrKysKIGh3L2hleGFnb24vbWFjaGluZV9jZmdfc2FyMjIz
MHBfYWRzcC5oLmluYyAgICB8ICA0NyArKysKIGh3L2hleGFnb24vbWFjaGluZV9jZmdfc204OTc1
X2Fkc3AuaC5pbmMgICAgICB8ICA0MiArKysKIGh3L2hleGFnb24vYXJkdWlub191bm9fcV9hZHNw
LmMgICAgICAgICAgICAgICB8ICA2MCArKysrCiBody9oZXhhZ29uL2hleC1ib2FyZC5jICAgICAg
ICAgICAgICAgICAgICAgICAgfCAgNDMgKystCiBody9oZXhhZ29uL3Fjb21fZHNwLmMgICAgICAg
ICAgICAgICAgICAgICAgICAgfCAgOTUgKysrKystCiBody9oZXhhZ29uL3FjczY0OTBfY2RzcC5j
ICAgICAgICAgICAgICAgICAgICAgfCAgIDcgKwogaHcvaGV4YWdvbi9zYTg3NzVwX2Nkc3AuYyAg
ICAgICAgICAgICAgICAgICAgIHwgICA5ICstCiBody9oZXhhZ29uL3NhODc5N19hZHNwMS5jICAg
ICAgICAgICAgICAgICAgICAgfCAxMTQgKysrKysrKysKIGh3L2hleGFnb24vc2E4Nzk3cF9uc3Aw
LmMgICAgICAgICAgICAgICAgICAgICB8ICAgNyArCiBody9oZXhhZ29uL3NhcjIyMzBwX2Fkc3Au
YyAgICAgICAgICAgICAgICAgICAgfCAxMDcgKysrKysrKwogaHcvaGV4YWdvbi9zYzg0ODB4cF9u
c3AwLmMgICAgICAgICAgICAgICAgICAgIHwgICA4ICstCiBody9oZXhhZ29uL3NtODk3NV9hZHNw
LmMgICAgICAgICAgICAgICAgICAgICAgfCAyMTUgKysrKysrKysrKysrKysKIGh3L2hleGFnb24v
c204OTc1X25zcC5jICAgICAgICAgICAgICAgICAgICAgICB8ICAxMCArCiBody9taXNjL3Fjb20t
cWRzcDZzcy1jbGsuYyAgICAgICAgICAgICAgICAgICAgfCAyMjggKysrKysrKysrKysrKystCiBo
dy9taXNjL3Fjb20tcWRzcDZzcy1wdWIuYyAgICAgICAgICAgICAgICAgICAgfCAyNzAgKysrKysr
KysrKysrKysrKysrCiBody9taXNjL3Fjb20tdGNzci5jICAgICAgICAgICAgICAgICAgICAgICAg
ICAgfCAyMDkgKysrKysrKysrKysrKysKIGxpbnV4LXVzZXIvaGV4YWdvbi9lbGZsb2FkLmMgICAg
ICAgICAgICAgICAgICB8ICAgNiArLQogdGFyZ2V0L2hleGFnb24vY3B1LmMgICAgICAgICAgICAg
ICAgICAgICAgICAgIHwgIDE5ICstCiB0YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMgICAgICAg
ICAgICAgICAgICAgfCAgIDIgKy0KIHRlc3RzL3F0ZXN0L2wydmljLXRlc3QuYyAgICAgICAgICAg
ICAgICAgICAgICB8ICAgOSArCiB0ZXN0cy9xdGVzdC9xY29tLWRzcC10ZXN0LmMgICAgICAgICAg
ICAgICAgICAgfCAyNDAgKysrKysrKysrKysrKysrKwogdGVzdHMvcXRlc3QvcWN0LXF0aW1lci10
ZXN0LmMgICAgICAgICAgICAgICAgIHwgICA5ICsKIGh3L2hleGFnb24vS2NvbmZpZyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAyOCArKwogaHcvaGV4YWdvbi9tZXNvbi5idWlsZCAgICAg
ICAgICAgICAgICAgICAgICAgIHwgICA0ICsKIGh3L21pc2MvS2NvbmZpZyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAgNiArCiBody9taXNjL21lc29uLmJ1aWxkICAgICAgICAgICAg
ICAgICAgICAgICAgICAgfCAgIDIgKwogLi4uL2hleGFnb24vdGVzdF9xY29tX2RzcF9maXJtd2Fy
ZS5weSAgICAgICAgIHwgIDU3ICsrKysKIDM2IGZpbGVzIGNoYW5nZWQsIDIwNzggaW5zZXJ0aW9u
cygrKSwgMjYgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ody9taXNj
L3Fjb20tcWRzcDZzcy1wdWIuaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvaHcvbWlzYy9x
Y29tLXRjc3IuaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L2hleGFnb24vbWFjaGluZV9jZmdfYXJk
dWlub191bm9fcV9hZHNwLmguaW5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgaHcvaGV4YWdvbi9tYWNo
aW5lX2NmZ19zYTg3OTdfYWRzcDEuaC5pbmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBody9oZXhhZ29u
L21hY2hpbmVfY2ZnX3NhcjIyMzBwX2Fkc3AuaC5pbmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBody9o
ZXhhZ29uL21hY2hpbmVfY2ZnX3NtODk3NV9hZHNwLmguaW5jCiBjcmVhdGUgbW9kZSAxMDA2NDQg
aHcvaGV4YWdvbi9hcmR1aW5vX3Vub19xX2Fkc3AuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L2hl
eGFnb24vc2E4Nzk3X2Fkc3AxLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBody9oZXhhZ29uL3NhcjIy
MzBwX2Fkc3AuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L2hleGFnb24vc204OTc1X2Fkc3AuYwog
Y3JlYXRlIG1vZGUgMTAwNjQ0IGh3L21pc2MvcWNvbS1xZHNwNnNzLXB1Yi5jCiBjcmVhdGUgbW9k
ZSAxMDA2NDQgaHcvbWlzYy9xY29tLXRjc3IuYwoKLS0gCjIuMzQuMQoK

