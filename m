Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5CF606A31F
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NHPwkUGo;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MCdISV/g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgtbh-0004Gp-S2; Thu, 24 Dec 2026 19:56:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xgtbc-0004Fc-Pe
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 19:56:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xgtbZ-0001pX-Sr
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 19:56:24 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP0Qxe01036849
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nXLp+tVR9OJTVquWh8RWg+4EQo/mUw2muiSWXYnLy5M=; b=NHPwkUGotBEDU51u
 2OVR3var4aLZAqp7AbZSMo7cmej6VneIvojtJ/Ao8jENg3Lu519krqIkbu3hvoE7
 RV1+iHdPHb7qw6fqqbpIi7BVWKgiVeewn4AktTLY7sAiWoYa9ht26UEteR8HWCZ0
 Ptxe5p6MNAM32PJIITKyCDuy/Cyna7253iXVbu58J1Cl5PPtgEvysc62s3fsYG65
 vGixf2jzh+BcTwmM0z20cMn28Lw011nvIgi31B7vlInFyg+KjFhLE11IUEjIpMIi
 vPwABi6/mIQplcz4WZImyfxJ2GFoHmLds6qTWpkzQTb1uy6fAg4eL/Lh8O+PsT2l
 t6c97A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rjvd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:56:19 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38ab6e9c69bso548280eec.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 16:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798160178; x=1798764978; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nXLp+tVR9OJTVquWh8RWg+4EQo/mUw2muiSWXYnLy5M=;
 b=MCdISV/gckOaCCf2MMyZv8M8u/MgE6+cdF9W8ndQ00wjGluw7EsGjf665Fuq4hZtx0
 QmyAt3nRICfllbXSFCe1jnBwTbpOr11+WAYCxwWvHJh7kFIgxkO3cUPC6E+qzNnzZUdB
 sYysyx39OjGzoZOsi6EAH9ejskdiWSvgTpUUQt7nyz2Sl1Ri7TRnxSWB4XcfB23Syhh6
 di+xo8vpDaS4H88ioaqJooMRBYxcmLTzImNTgqW2R2ztqKVMmHR8tjVvbtLj9AgGmxeq
 s4c3sRS1bLavhhgAXhH8OikBplpwtilAfIyl7z1SC1lAN4DGJMTg+0nG4ORqr+mOhCFZ
 glQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798160178; x=1798764978;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nXLp+tVR9OJTVquWh8RWg+4EQo/mUw2muiSWXYnLy5M=;
 b=B8WDmeEiBuDiLXbtKkdKqfFJBMs3EsUZwqxH2PfytkG2A3VMph0+jnB328FankS06U
 lqhRa6+DyvJ4HqCfP3zS7a9Oreamyq7yPNZSXcKnlgr+1NKHtveeM3nqC/RM70qPmSfH
 FyANTUGCSoHhCyWsX9J1R1zLrl5s3fYYOdXBKobOXiJoobpMQjDPowkRbwz6lvVwfJMB
 EPyrgBec5zjPnVLoPS1PIjGpJuIyOY4yXVfj5D5KJv/jYh7/L3rq1I11qY38PFWKr9yk
 fbeG20IJli/ErmGESWs+PHmuCThCr7BE65reTkLx8pTfjan+sD12QOuDIXBGQ6yPQYsS
 gxtQ==
X-Gm-Message-State: AB4q+uE43gpvY1OVS6fyHUrXSiiVSUJAQcoiZmNdYoLmH/9lvAg4uH92
 GvdW6yReMQoN4riQH5ABaOK2npnoO52Ez4cSHdlIOrAB2Lh1Wlh7gTjM9MsodpxIZtUJuqynhEp
 6o0XWBSaqwJnTfZzOUVSYKEEOkS8tTX7BwExCjSOgD5f7J9W3SU9MtFTlZbaDOya+Jw==
X-Gm-Gg: AZFdTZddSwEQq+SAVb260vr0RZt4g3hEacxyJ2PvaeCcSmXFDezyl/BXpTEim22gJg5
 Wz+kaOSdtSEtl0qi6bXbVrliTxbH1Wi0g7X8PHxnvzRXHqR3s8giPS46zGnZrpS/NaRxKBx6NHA
 V8oymZDh5nPAPS3puy27bZRBqZcIbfEs0Sd2kHSTa298iPWwNBuGk9OhGbQqaYiDBwyjbMRMW3r
 4Z2+yfJQcbpZQP1FcSKwYXbPVkyNEaXLP9w5pnW+z3FcRmPsTh9OO83T8n2Z7YAOOsNKn1GGtR0
 4Cohj1nQ3Vat4dmX9Q0+HZMbYca5Ijixtw4uOysOkBNCwfoKUrzvofBj8+b6Pa5aEUMgPIuTO0A
 lBCpsnXBLSchn3mT/VehjiT7FhCmiwQS2o4KwdxF4uCBALZtfn//aytprmwpX7r1TamtCdhR/eI
 6Br/A+lx80ecL4kQgd5A8eqceeTOZyvOW2
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr9119752c88.31.1798160178341; 
 Thu, 24 Dec 2026 16:56:18 -0800 (PST)
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr9119728c88.31.1798160177836; 
 Thu, 24 Dec 2026 16:56:17 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm54990182c88.5.2026.12.24.16.56.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 16:56:17 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>, Brian Cain <brian.cain@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 01/11] target/hexagon: don't use HVX on a core that has none
Date: Thu, 24 Dec 2026 16:56:05 -0800
Message-Id: <20261225005615.1686630-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
References: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: khLBLvO3sX9Kzunqi4b-3XWDnjIZAOyY
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2dbf33 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=S0DDHT-wO1gAzOLv:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ItUJzeGs0MN15rfv3zQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMyBTYWx0ZWRfXyi460sobawIs
 Ay7ShLX+uUmGzknUOrkbViHVEbxvWf1TRyNve6MOriDA83xE+ezc9JsJHBuAf/UckZL7YzWUX+a
 wB9JZuZUbs0IIZVTTkZB21EWqDbo1DI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMyBTYWx0ZWRfXwykAbhikpAGx
 jOCedXiMxKp/fuKOudqHVbM271/2lECZ0Fohqr8GpLhl86chIB2bfol5BH/9LEfaNHAy2hffQxN
 zGUlCOubQzogquFaxEp5aOiNPXmUCkmaHipq59WL/SgSDlrC4/4j69d4+TE1gA7xOVNjPXcsR2s
 tJrkEyNpoeI+uG+erxXN6D6sDP8HpNgawBb37U15biK34tdFj7tU63q/4/D+mOmSqRV+anQe2yD
 OhYahVWKlsIp7gCTgwBlhn58sWU7poZWPwjTu5YpezwR3UahvBr/eyeWsr0Iq0dkqxzu35B8wWn
 b4vrGPN9Lnyd/XwGq4bxK3sujlyKvXoboPkHTUTPEvtWOhLkTJv6Kk+Sfg5LfnN3WGuHST8aFZY
 r+USq4le5I9mFH3f/IHeQBFOSdwsGmMmVBH1pmJqmNN0woPmZY+cW5fwhvJIon7H6rsQrfx4q/j
 n5Ren2tTpXfs3SRCN/A==
X-Proofpoint-GUID: khLBLvO3sX9Kzunqi4b-3XWDnjIZAOyY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aGV4YWdvbl9kdW1wKCkgZGVyZWZlcmVuY2VkIHRoZSB2ZWN0b3IgcmVnaXN0ZXJzIG9mIGEgY29y
ZSB3aXRob3V0IEhWWApjb250ZXh0cywgd2hpY2ggY3Jhc2hlZCBRRU1VIG9uICJpbmZvIHJlZ2lz
dGVycyIuICBTa2lwIHRoZW0gdGhlcmUsIGluCnRoZSBnZGJzdHViJ3MgSFZYIGdyb3VwIGFuZCBp
biB0aGUgU1NSLlhFL1hBIGNvbnRleHQgY2hlY2tzIGZvciBzdWNoIGEKY29yZSwgYW5kIHJlcG9y
dCB0aGUgSFZYIGh3Y2FwIG9ubHkgZnJvbSB2NjAgb24uCgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBD
YWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogbGludXgtdXNlci9oZXhhZ29u
L2VsZmxvYWQuYyB8ICA2ICsrKystLQogdGFyZ2V0L2hleGFnb24vY3B1LmMgICAgICAgICB8IDE5
ICsrKysrKysrKysrKysrKy0tLS0KIHRhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYyAgfCAgMiAr
LQogMyBmaWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2xpbnV4LXVzZXIvaGV4YWdvbi9lbGZsb2FkLmMgYi9saW51eC11c2VyL2hleGFn
b24vZWxmbG9hZC5jCmluZGV4IDQ2MjMyYmFlNWQ3Li5lYzg3NzE4OGIwZiAxMDA2NDQKLS0tIGEv
bGludXgtdXNlci9oZXhhZ29uL2VsZmxvYWQuYworKysgYi9saW51eC11c2VyL2hleGFnb24vZWxm
bG9hZC5jCkBAIC04Niw4ICs4NiwxMCBAQCBhYmlfdWxvbmcgZ2V0X2VsZl9od2NhcChDUFVTdGF0
ZSAqY3MpCiAgICAgICAgIHJldHVybiAwOwogICAgIH0KIAotICAgIGh3Y2FwcyB8PSBIV0NBUF9I
RVhBR09OX0hWWDsKLSAgICBod2NhcHMgfD0gSFdDQVBfSEVYQUdPTl9IVlhfTEVOR1RIXzEyOEI7
CisgICAgaWYgKGhleF92ZXIgPj0gSEVYX1ZFUl9WNjApIHsKKyAgICAgICAgaHdjYXBzIHw9IEhX
Q0FQX0hFWEFHT05fSFZYOworICAgICAgICBod2NhcHMgfD0gSFdDQVBfSEVYQUdPTl9IVlhfTEVO
R1RIXzEyOEI7CisgICAgfQogICAgIGlmIChoZXhfdmVyID49IEhFWF9WRVJfVjY4KSB7CiAgICAg
ICAgIGh3Y2FwcyB8PSBIV0NBUF9IRVhBR09OX0hWWF9JRUVFX0ZQOwogICAgIH0KZGlmZiAtLWdp
dCBhL3RhcmdldC9oZXhhZ29uL2NwdS5jIGIvdGFyZ2V0L2hleGFnb24vY3B1LmMKaW5kZXggNWVi
YzhiZWJkYWIuLmM3MjU1MjYxMjZjIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9jcHUuYwor
KysgYi90YXJnZXQvaGV4YWdvbi9jcHUuYwpAQCAtMzA3LDcgKzMwNyw3IEBAIHZvaWQgaGV4YWdv
bl9kdW1wKENQVUhleGFnb25TdGF0ZSAqZW52LCBGSUxFICpmLCBpbnQgZmxhZ3MpCiAjZW5kaWYK
ICAgICBxZW11X2ZwcmludGYoZiwgIn1cbiIpOwogCi0gICAgaWYgKGZsYWdzICYgQ1BVX0RVTVBf
RlBVKSB7CisgICAgaWYgKChmbGFncyAmIENQVV9EVU1QX0ZQVSkgJiYgaGV4X2h2eChlbnYpKSB7
CiAgICAgICAgIHFlbXVfZnByaW50ZihmLCAiVmVjdG9yIFJlZ2lzdGVycyA9IHtcbiIpOwogICAg
ICAgICBmb3IgKGludCBpID0gMDsgaSA8IE5VTV9WUkVHUzsgaSsrKSB7CiAgICAgICAgICAgICBw
cmludF92cmVnKGYsIGVudiwgaSwgdHJ1ZSk7CkBAIC01NTYsNiArNTU2LDE1IEBAIHN0YXRpYyB2
b2lkIGhleGFnb25fY3B1X2Rpc2FzX3NldF9pbmZvKGNvbnN0IENQVVN0YXRlICpjcywKICAgICBp
bmZvLT50YXJnZXRfaW5mbyA9ICZjcHUtPmNmZzsKIH0KIAorc3RhdGljIGJvb2wgaGV4YWdvbl9j
cHVfaGFzX2h2eChIZXhhZ29uQ1BVICpjcHUpCit7CisjaWZkZWYgQ09ORklHX1VTRVJfT05MWQor
ICAgIHJldHVybiBjcHUtPmNmZy5oZXhfZGVmLT5oZXhfdmVyc2lvbiA+PSBIRVhfVkVSX1Y2MDsK
KyNlbHNlCisgICAgcmV0dXJuIGNwdS0+aHZ4X2N0eFswXTsKKyNlbmRpZgorfQorCiBzdGF0aWMg
Ym9vbCBoZXhhZ29uX2NwdV9oYXNfaGx4KEhleGFnb25DUFUgKmNwdSkKIHsKICAgICBpZiAoY3B1
LT5jZmcuaGV4X2RlZi0+aGV4X3ZlcnNpb24gPCBIRVhfVkVSX1Y4NSkgewpAQCAtNjAxLDkgKzYx
MCwxMSBAQCBzdGF0aWMgdm9pZCBoZXhhZ29uX2NwdV9yZWFsaXplKERldmljZVN0YXRlICpkZXYs
IEVycm9yICoqZXJycCkKICNlbmRpZgogICAgIGNwdV9lbnYoY3MpLT5obXhfc3RhdGUgPSBjcHUt
PmhteDsKIAotICAgIGdkYl9yZWdpc3Rlcl9jb3Byb2Nlc3NvcihjcywgaGV4YWdvbl9odnhfZ2Ri
X3JlYWRfcmVnaXN0ZXIsCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAgIGhleGFnb25faHZ4
X2dkYl93cml0ZV9yZWdpc3RlciwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ2RiX2Zp
bmRfc3RhdGljX2ZlYXR1cmUoImhleGFnb24taHZ4LnhtbCIpKTsKKyAgICBpZiAoaGV4YWdvbl9j
cHVfaGFzX2h2eChjcHUpKSB7CisgICAgICAgIGdkYl9yZWdpc3Rlcl9jb3Byb2Nlc3Nvcihjcywg
aGV4YWdvbl9odnhfZ2RiX3JlYWRfcmVnaXN0ZXIsCisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBoZXhhZ29uX2h2eF9nZGJfd3JpdGVfcmVnaXN0ZXIsCisgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBnZGJfZmluZF9zdGF0aWNfZmVhdHVyZSgiaGV4YWdvbi1odngueG1s
IikpOworICAgIH0KIAogICAgIGlmIChoZXhhZ29uX2NwdV9oYXNfaGx4KGNwdSkpIHsKICAgICAg
ICAgZ2RiX3JlZ2lzdGVyX2NvcHJvY2Vzc29yKGNzLCBoZXhhZ29uX2hseF9nZGJfcmVhZF9yZWdp
c3RlciwKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYyBiL3RhcmdldC9o
ZXhhZ29uL2NwdV9oZWxwZXIuYwppbmRleCBmZjlhNzZkNDg0NC4uYTA2ZmYzMGFiNzUgMTAwNjQ0
Ci0tLSBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYworKysgYi90YXJnZXQvaGV4YWdvbi9j
cHVfaGVscGVyLmMKQEAgLTQ3Niw3ICs0NzYsNyBAQCB2b2lkIGhleGFnb25fbW9kaWZ5X3NzcihD
UFVIZXhhZ29uU3RhdGUgKmVudiwgdWludDMyX3QgbmV3LCB1aW50MzJfdCBvbGQpCiAgICAgYm9v
bCB4YV9jaGFuZ2VkID0gR0VUX1NTUl9GSUVMRChTU1JfWEEsIG5ldykgIT0gR0VUX1NTUl9GSUVM
RChTU1JfWEEsIG9sZCk7CiAgICAgYm9vbCB4ZV9jaGFuZ2VkID0gR0VUX1NTUl9GSUVMRChTU1Jf
WEUsIG5ldykgIT0gR0VUX1NTUl9GSUVMRChTU1JfWEUsIG9sZCk7CiAKLSAgICBpZiAoeGFfY2hh
bmdlZCB8fCB4ZV9jaGFuZ2VkKSB7CisgICAgaWYgKGVudl9hcmNoY3B1KGVudiktPmh2eF9jdHhb
MF0gJiYgKHhhX2NoYW5nZWQgfHwgeGVfY2hhbmdlZCkpIHsKICAgICAgICAgdW5zaWduZWQgaWR4
ID0geGFfY2hhbmdlZAogICAgICAgICAgICAgPyBoZXhhZ29uX2h2eF9zZWxlY3RfY29udGV4dChl
bnYsIG5ldykKICAgICAgICAgICAgIDogaGV4YWdvbl9odnhfY29udGV4dF9pbmRleChlbnZfYXJj
aGNwdShlbnYpLAotLSAKMi4zNC4xCgo=

