Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AF9606A320
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jPQuQ0aM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SMAfD2/4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgtc1-0004NY-55; Thu, 24 Dec 2026 19:56:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xgtbm-0004JG-Jn
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 19:56:35 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xgtbk-0003pF-Eg
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 19:56:34 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP0SFPp1039330
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:56:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LIgukA4gCnfkcnhdQzD24PGQ+X0bwoIt/QCGY5IsSnI=; b=jPQuQ0aMO9aR97C/
 FAcIIUxRssETk1DaiV9rpaoTquFDQAtqTJeqlHbPfytklVD+zHZOUDLm0qKhLFgO
 JUswe77PqYmBFxTzko5Vc1eT3hf4z3ZH0cr5LA3tnveoj1oN+N5nioFxZVYSqp3T
 gUYNWXvIRJ4J2tRR5Mf2oQnhUd4uKrRNP7omxU+Jh6A0DdZ7FOBJw6uniyiPHqP8
 outxQzdPcuhoKovTk3M+CVevym6LRN6w3petd0I593/Rk42+3sZhGzkxzjWaWytK
 hE5chJK6e6gRwGaaWA7rgvlcuNZZQH2t0OGSXnKFDPy/OT0koeMVO4f78S5u16yr
 ERTnrQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rjvx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 00:56:31 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38aa9241cf0so2063936eec.1
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 16:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798160190; x=1798764990; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LIgukA4gCnfkcnhdQzD24PGQ+X0bwoIt/QCGY5IsSnI=;
 b=SMAfD2/4dJWX/9D+WRvfBsqqr7wWRqGkWvx3Q8ARYcKWZtvdy4AQRzFJGCg9eh6cbY
 1YNkLWLsUN0YN93Xm+u+tih/EbiqsrPxCuWnDkUOIDXnKFDbwzFf+Py5wP4TqOg+TT9L
 Gq3OSHUQ6tGB0rCXIvJy/sx7WIwd7viU2sL48hSzrQVI1mJjno7VfyKEVwon3/482GI9
 qRi37Ad4ehJzyIWuyoyklVljK6KIGqMHW+12oHAx1BR8mW9ibxnhf59fq37AZIA5l3x+
 KIGCSsbDk5JHDPkRX0336hMfFKpM/ZlneOMKVkmJJEPiVKmqc4Xwiac3vaON//CwKbIT
 9ecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798160190; x=1798764990;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LIgukA4gCnfkcnhdQzD24PGQ+X0bwoIt/QCGY5IsSnI=;
 b=mInc1yG4LmKmc4GJvnuCKytOhd4EVBZ+wYNi4tiUfzCH0YgGvEyNtNW9VcsyLkAZ1W
 JgtD+T+FtvFeDf7Lg+Px9SjvGqeEmRDsTVMxfnaPBhOBKK/Bk6J1fvyNyhl+J3TuUZ5S
 L15S4YQUP9VIbnvDYzm8eRLYd5jOHezOrytoDQTSq8RjKA2InhtH9NI/MinOiutuQeTF
 b4pnygW+2HEb/oEo2qZrdPKOwqxK4xTb4eDork3covjCQfIMI5ZKt4lMaZyfmz4kwAlZ
 Z7UqqmQsDWcfXClRpjlkC1v9cGUnzs/Lzr+LQLBA4rHbRwpd2lDP43b6aImU2HW697ez
 wm2g==
X-Gm-Message-State: AB4q+uE64U4uyrD3MxPHIDRU8WDLdTmRZzmFnpOyRhukausRJGFx0GJq
 EAzKK+6xsSKHY0d/DRl+hm6iE5KHTJ5mf7+eA7jUuFum9VkwyH1wzEjxAHOuNLVCS4FF35IT7a5
 IQ0as4ZMPr9e3VmHmCs9hi7eiDxuqVoEUd9ZKg79iNndGvMkpmwxyh+GbyEt9h0pKAQ==
X-Gm-Gg: AZFdTZc5uAZPQNrnBJVnJ+H4kaJKHMccesBetniUYg0iXdQnGP+zasbeC5Vi3W7lyUE
 PqqDArZynvhC+F4sRoUUpdro5pO+MXLs8hknleQwBUaFP7PGKer+oBImoFvHIvXlJnIMghe6eya
 X4zJQcLxealQew7fg3wYq4V786cQYNhAf+Z45ps/phtb+Pw4BB9CLmMvHdMnlBZBEGl9opxT4z9
 MtjzAoXf72mvec46KamQWxtZiGUtqKtWXH2m5LXg3OVzUUOHWQ3KbFOtWUqjbk+9mJcml4FLHOP
 f5lvg5I4zypgZwUJ8ZUe4ezpzjJOSCJ3HFCQoC8/qA6SPGlKbSRrtxK2Q1J3Cf5ssnoCrRggH+w
 uiUI7GWpy2YZMmZ+iViTZLfEL8S+wmxf9DjCcuik2Adh+dnGE3GS+15xSnuWuKvNN9n3WZS4Zkb
 ZmrDA5haHXGTwabFjQqi0LVayCGDYu5l+v
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id
 5a478bee46e88-38ad4a4976bmr12181327eec.4.1798160190450; 
 Thu, 24 Dec 2026 16:56:30 -0800 (PST)
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id
 5a478bee46e88-38ad4a4976bmr12181301eec.4.1798160189918; 
 Thu, 24 Dec 2026 16:56:29 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm54990182c88.5.2026.12.24.16.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 16:56:29 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>, Brian Cain <brian.cain@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 09/11] hw/hexagon: add the SM8950 ADSP machine
Date: Thu, 24 Dec 2026 16:56:13 -0800
Message-Id: <20261225005615.1686630-10-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
References: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: I-1oThMcYx_aZ46Dq4S7S6foG7GPY8Yj
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2dbf3f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=BJ_ieuTasOMoqA1puksA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMyBTYWx0ZWRfX0nslEnS3u3v2
 MKCMeCxgJNmbhFN2aon4Y9cIVO1lWyLnxDHofmiwnDeagt06Vr7tZ8AkNWnfZnfr7IWILKqX1pU
 CqYVuFPMiLvD8e7f0Hf2B++6MdlqDl0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMyBTYWx0ZWRfX0aaZC+UbD44/
 fjHS25xVKyf4LTDzBFto8iP7qwd9ywGpgYKqq+Sj+dfVI8+jC2f38+c1FMMVDillevN6ik3tXOo
 igpct53W61Dh8Ho6xDv4UdFFuJd3E1ffPnzN9nmJCKQh85ZaUbNPHao8EGFrYNrrwVoT23PfXYK
 OjpnVXzP5EmoOvdiFEvwyJNCRLChLbqeKwxMolFLSEGN0yaTaifm3Y1HB+N09aX6aLDkROKkmRZ
 NNzDF9WcgzwMyP3TvbNB4DgakpRlrERXFi7Po9gqfv6wi8Ru+fABP75yyTBHSAxc4ruIXBxVtG0
 s9u5jy5BQt0E/9cnNl+QtX9Mg4+phu+s18JVP4xwkZRjJUwyky0yILDIVqTr1a4qEhxGiRglge7
 Pqvcr+urNWSP9gYhQiECV40C8kpCkA2nW4l497Csz6pzf5aapBVc6ifxZfxQ3ybJpEUjYKtHXgf
 jOmR/cLb9qp3s2LYmyg==
X-Proofpoint-GUID: I-1oThMcYx_aZ46Dq4S7S6foG7GPY8Yj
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFNNODk1MCBBRFNQIHNoYXJlcyBpdHMgTFBBU1Mgd2l0aCB0aGUgU004OTc1LCBzbyBhZGQg
aXQgYXMgYSB2YXJpYW50Cm9mIHRoYXQgbWFjaGluZS4gIEl0IGhhcyBpdHMgb3duIFNvQyBhbmQg
UURTUDZTUyB2ZXJzaW9ucywgZGV2aWNlIHRyZWUKc2l6ZSwgY2hpcCBmYW1pbHksIGFuZCBMTEND
IGlzbGFuZCBzaXplLgoKQWRkIGl0IHRvIHRoZSBnZW5lcmljIHF0ZXN0cywgYW5kIGEgZnVuY3Rp
b25hbCB0ZXN0LgoKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVh
bGNvbW0uY29tPgotLS0KIGh3L2hleGFnb24vc204OTc1X2Fkc3AuYyAgICAgICAgICAgICAgICAg
ICAgICB8IDI4ICsrKysrKysrKysrKysrKysrKy0KIHRlc3RzL3F0ZXN0L2wydmljLXRlc3QuYyAg
ICAgICAgICAgICAgICAgICAgICB8ICAxICsKIHRlc3RzL3F0ZXN0L3Fjb20tZHNwLXRlc3QuYyAg
ICAgICAgICAgICAgICAgICB8ICA1ICsrKysKIHRlc3RzL3F0ZXN0L3FjdC1xdGltZXItdGVzdC5j
ICAgICAgICAgICAgICAgICB8ICAxICsKIC4uLi9oZXhhZ29uL3Rlc3RfcWNvbV9kc3BfZmlybXdh
cmUucHkgICAgICAgICB8IDE3ICsrKysrKysrKysrCiA1IGZpbGVzIGNoYW5nZWQsIDUxIGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ody9oZXhhZ29uL3NtODk3NV9h
ZHNwLmMgYi9ody9oZXhhZ29uL3NtODk3NV9hZHNwLmMKaW5kZXggODI3MmM0NjMzNGYuLmJkY2Nm
OWU4NmJlIDEwMDY0NAotLS0gYS9ody9oZXhhZ29uL3NtODk3NV9hZHNwLmMKKysrIGIvaHcvaGV4
YWdvbi9zbTg5NzVfYWRzcC5jCkBAIC0xLDUgKzEsNSBAQAogLyoKLSAqIFNNODk3NSBMUEFTUyBB
RFNQLgorICogU004OTc1IGFuZCBTTTg5NTAgTFBBU1MgQURTUC4KICAqCiAgKiBDb3B5cmlnaHQg
KGMpIFF1YWxjb21tIFRlY2hub2xvZ2llcywgSW5jLiBhbmQvb3IgaXRzIHN1YnNpZGlhcmllcy4K
ICAqIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4wLW9yLWxhdGVyCkBAIC0xOCw2ICsx
OCw3IEBACiAjaW5jbHVkZSAibWFjaGluZV9jZmdfc204OTc1X2Fkc3AuaC5pbmMiCiAKICNkZWZp
bmUgVFlQRV9TTTg5NzVfQURTUF9NQUNISU5FIE1BQ0hJTkVfVFlQRV9OQU1FKCJzbTg5NzUtYWRz
cCIpCisjZGVmaW5lIFRZUEVfU004OTUwX0FEU1BfTUFDSElORSBNQUNISU5FX1RZUEVfTkFNRSgi
c204OTUwLWFkc3AiKQogCiAvKiBRRFNQNlNTIGNsb2NrIGNvbnRyb2xsZXI6IHRoZSBQTEwsIGFu
ZCB0aGUgcm9vdCBjbG9jayBnZW5lcmF0b3IgYWZ0ZXIgaXQgKi8KICNkZWZpbmUgQURTUF9RNl9D
Q19CQVNFICAgICAgIDB4MDcwNDAwMDBVTApAQCAtMTY2LDYgKzE2NywxNSBAQCBzdGF0aWMgY29u
c3QgU204OTc1QWRzcFZhcmlhbnQgc204OTc1X2Fkc3BfdmFyaWFudCA9IHsKICAgICAucWRzcDZz
c192ZXJzaW9uID0gMHgxMDAyMDAwMCwKIH07CiAKK3N0YXRpYyBjb25zdCBTbTg5NzVBZHNwVmFy
aWFudCBzbTg5NTBfYWRzcF92YXJpYW50ID0geworICAgIC5zb2MgPSAic204OTUwIiwKKyAgICAu
aXNsYW5kX3NpemUgPSAweDAwNWMwMDAwLAorICAgIC5kZXZ0cmVlX3NpemUgPSAweDMwMDAwLAor
ICAgIC5jaGlwX2ZhbWlseV9pZCA9IDB4MDBhZDAwMDAsCisgICAgLnNvY19od192ZXJzaW9uID0g
MHhhMDJhMDEwMCwKKyAgICAucWRzcDZzc192ZXJzaW9uID0gMHgxMDA1MDAwMCwKK307CisKIHN0
YXRpYyBjb25zdCBRY29tRHNwTWFjaGluZUluZm8gc204OTc1X2Fkc3BfaW5mbyA9IHsKICAgICAu
ZGVzYyA9ICJTTTg5NzUgTFBBU1MgQURTUCIsCiAgICAgLmNwdV90eXBlID0gSEVYQUdPTl9DUFVf
VFlQRV9OQU1FKCJ2ODMiKSwKQEAgLTE3NywxMiArMTg3LDI4IEBAIHN0YXRpYyBjb25zdCBRY29t
RHNwTWFjaGluZUluZm8gc204OTc1X2Fkc3BfaW5mbyA9IHsKICAgICAuaW5pdF9kZXZpY2VzID0g
c204OTc1X2Fkc3BfaW5pdF9kZXZpY2VzLAogfTsKIAorc3RhdGljIGNvbnN0IFFjb21Ec3BNYWNo
aW5lSW5mbyBzbTg5NTBfYWRzcF9pbmZvID0geworICAgIC5kZXNjID0gIlNNODk1MCBMUEFTUyBB
RFNQIiwKKyAgICAuY3B1X3R5cGUgPSBIRVhBR09OX0NQVV9UWVBFX05BTUUoInY4MyIpLAorICAg
IC5jcHVzID0gNiwKKyAgICAucmV2ID0gdjgzbV8xX3JldiwKKyAgICAuY2ZnID0gJnNtODk3NV9h
ZHNwLAorICAgIC5rZXJuZWxfYWRkciA9IDB4YTAwMDAwMDAsCisgICAgLnZhcmlhbnQgPSAmc204
OTUwX2Fkc3BfdmFyaWFudCwKKyAgICAuaW5pdF9kZXZpY2VzID0gc204OTc1X2Fkc3BfaW5pdF9k
ZXZpY2VzLAorfTsKKwogc3RhdGljIGNvbnN0IFR5cGVJbmZvIHNtODk3NV9hZHNwX3R5cGVzW10g
PSB7CiAgICAgewogICAgICAgICAubmFtZSA9IFRZUEVfU004OTc1X0FEU1BfTUFDSElORSwKICAg
ICAgICAgLnBhcmVudCA9IFRZUEVfUUNPTV9EU1BfTUFDSElORSwKICAgICAgICAgLmNsYXNzX2lu
aXQgPSBxY29tX2RzcF9jbGFzc19pbml0LAogICAgICAgICAuY2xhc3NfZGF0YSA9ICZzbTg5NzVf
YWRzcF9pbmZvLAorICAgIH0sIHsKKyAgICAgICAgLm5hbWUgPSBUWVBFX1NNODk1MF9BRFNQX01B
Q0hJTkUsCisgICAgICAgIC5wYXJlbnQgPSBUWVBFX1FDT01fRFNQX01BQ0hJTkUsCisgICAgICAg
IC5jbGFzc19pbml0ID0gcWNvbV9kc3BfY2xhc3NfaW5pdCwKKyAgICAgICAgLmNsYXNzX2RhdGEg
PSAmc204OTUwX2Fkc3BfaW5mbywKICAgICB9LAogfTsKIApkaWZmIC0tZ2l0IGEvdGVzdHMvcXRl
c3QvbDJ2aWMtdGVzdC5jIGIvdGVzdHMvcXRlc3QvbDJ2aWMtdGVzdC5jCmluZGV4IGE1M2M5Y2E5
NDFhLi4yZjkyMTFiOTI0ZiAxMDA2NDQKLS0tIGEvdGVzdHMvcXRlc3QvbDJ2aWMtdGVzdC5jCisr
KyBiL3Rlc3RzL3F0ZXN0L2wydmljLXRlc3QuYwpAQCAtNTksNiArNTksNyBAQCBzdGF0aWMgY29u
c3QgTDJWSUNNYWNoaW5lQ2ZnIGwydmljX21hY2hpbmVzW10gPSB7CiAgICAgeyAic2E4Nzk3cC1u
c3AwIiwgJnNhODc5N3BfbnNwMCB9LAogICAgIHsgInNtODk3NS1uc3AiLCAmc204OTc1X25zcCB9
LAogICAgIHsgInNtODk3NS1hZHNwIiwgJnNtODk3NV9hZHNwIH0sCisgICAgeyAic204OTUwLWFk
c3AiLCAmc204OTc1X2Fkc3AgfSwKICAgICB7ICJzYTg3OTctYWRzcDEiLCAmc2E4Nzk3X2Fkc3Ax
IH0sCiAgICAgeyAic2FyMjIzMHAtYWRzcCIsICZzYXIyMjMwcF9hZHNwIH0sCiB9OwpkaWZmIC0t
Z2l0IGEvdGVzdHMvcXRlc3QvcWNvbS1kc3AtdGVzdC5jIGIvdGVzdHMvcXRlc3QvcWNvbS1kc3At
dGVzdC5jCmluZGV4IGRkZGY4ODhhMTYyLi5hZTM3YWFiYTRhZSAxMDA2NDQKLS0tIGEvdGVzdHMv
cXRlc3QvcWNvbS1kc3AtdGVzdC5jCisrKyBiL3Rlc3RzL3F0ZXN0L3Fjb20tZHNwLXRlc3QuYwpA
QCAtMzMsNiArMzMsNyBAQCBzdGF0aWMgY29uc3QgY2hhciAqY29uc3QgcWNvbV9kc3BfbWFjaGlu
ZXNbXSA9IHsKICAgICAic2FyMjIzMHAtYWRzcCIsCiAgICAgInNhODc5Ny1hZHNwMSIsCiAgICAg
InNtODk3NS1hZHNwIiwKKyAgICAic204OTUwLWFkc3AiLAogfTsKIAogc3RhdGljIHZvaWQgdGVz
dF9jb25zb2xlKGNvbnN0IHZvaWQgKm1hY2hpbmUpCkBAIC0xMTIsNiArMTEzLDcgQEAgc3RhdGlj
IGNvbnN0IFRjc3JDYXNlIHRjc3JfY2FzZXNbXSA9IHsKICAgICB7ICJzYXIyMjMwcC1hZHNwIiwg
MHgwMWY0MDAwMCwgMHgwMWZjODAwMCwgMHhhMDFmMDEwMCwgMHhmZmZmIH0sCiAgICAgeyAic2E4
Nzk3LWFkc3AxIiwgMHgwMWY0MDAwMCwgMHgwMWZjODAwMCwgMHhhMDE3MDIwMSwgMHhmZmZmIH0s
CiAgICAgeyAic204OTc1LWFkc3AiLCAweDAzYWQzMDAwLCAweDAzYWQxMDAwLCAweGEwMjMwMjAw
LCAweGZmZmYgfSwKKyAgICB7ICJzbTg5NTAtYWRzcCIsIDB4MDNhZDMwMDAsIDB4MDNhZDEwMDAs
IDB4YTAyYTAxMDAsIDB4ZmZmZiB9LAogfTsKIAogc3RhdGljIHZvaWQgdGVzdF90Y3NyKGNvbnN0
IHZvaWQgKmRhdGEpCkBAIC0xNjQsNiArMTY2LDggQEAgc3RhdGljIGNvbnN0IFB1YkNhc2UgcHVi
X2Nhc2VzW10gPSB7CiAgICAgICAweDEwMDAwIH0sCiAgICAgeyAic204OTc1LWFkc3AiLCAweDA3
MDAwMDAwLCAweDEwMDIwMDAwLCAweGExMzgwMDAwLCAweDAwYWEwMDAwLAogICAgICAgMHgyYzAw
MCB9LAorICAgIHsgInNtODk1MC1hZHNwIiwgMHgwNzAwMDAwMCwgMHgxMDA1MDAwMCwgMHhhMTM4
MDAwMCwgMHgwMGFkMDAwMCwKKyAgICAgIDB4MzAwMDAgfSwKIH07CiAKIHN0YXRpYyB2b2lkIHRl
c3RfcWRzcDZzc19wdWIoY29uc3Qgdm9pZCAqZGF0YSkKQEAgLTI0OSw2ICsyNTMsNyBAQCB0eXBl
ZGVmIHN0cnVjdCBRNkNjQ2FzZSB7CiBzdGF0aWMgY29uc3QgUTZDY0Nhc2UgcTZfY2NfY2FzZXNb
XSA9IHsKICAgICB7ICJzYTg3OTctYWRzcDEiLCAweDA2MDQwMDAwIH0sCiAgICAgeyAic204OTc1
LWFkc3AiLCAweDA3MDQwMDAwIH0sCisgICAgeyAic204OTUwLWFkc3AiLCAweDA3MDQwMDAwIH0s
CiB9OwogCiBzdGF0aWMgdm9pZCB0ZXN0X3E2X2NjKGNvbnN0IHZvaWQgKmRhdGEpCmRpZmYgLS1n
aXQgYS90ZXN0cy9xdGVzdC9xY3QtcXRpbWVyLXRlc3QuYyBiL3Rlc3RzL3F0ZXN0L3FjdC1xdGlt
ZXItdGVzdC5jCmluZGV4IDQxM2E0ZWRiOGEwLi42MjgwZTk0ZTA2ZSAxMDA2NDQKLS0tIGEvdGVz
dHMvcXRlc3QvcWN0LXF0aW1lci10ZXN0LmMKKysrIGIvdGVzdHMvcXRlc3QvcWN0LXF0aW1lci10
ZXN0LmMKQEAgLTM1Niw2ICszNTYsNyBAQCBzdGF0aWMgY29uc3QgUXRpbWVyTWFjaGluZUNmZyBx
dGltZXJfbWFjaGluZXNbXSA9IHsKICAgICB7ICJzYTg3OTdwLW5zcDAiLCAmc2E4Nzk3cF9uc3Aw
IH0sCiAgICAgeyAic204OTc1LW5zcCIsICZzbTg5NzVfbnNwIH0sCiAgICAgeyAic204OTc1LWFk
c3AiLCAmc204OTc1X2Fkc3AgfSwKKyAgICB7ICJzbTg5NTAtYWRzcCIsICZzbTg5NzVfYWRzcCB9
LAogICAgIHsgInNhODc5Ny1hZHNwMSIsICZzYTg3OTdfYWRzcDEgfSwKICAgICB7ICJzYXIyMjMw
cC1hZHNwIiwgJnNhcjIyMzBwX2Fkc3AgfSwKIH07CmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlv
bmFsL2hleGFnb24vdGVzdF9xY29tX2RzcF9maXJtd2FyZS5weSBiL3Rlc3RzL2Z1bmN0aW9uYWwv
aGV4YWdvbi90ZXN0X3Fjb21fZHNwX2Zpcm13YXJlLnB5CmluZGV4IDExNDQwMTA5ZDY2Li45NTA0
OTczNzc3ZiAxMDA3NTUKLS0tIGEvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfcWNvbV9k
c3BfZmlybXdhcmUucHkKKysrIGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfcWNvbV9k
c3BfZmlybXdhcmUucHkKQEAgLTEwMyw2ICsxMDMsMjMgQEAgZGVmIHRlc3Rfc2E4Nzk3X2Fkc3Ax
X2Zpcm13YXJlKHNlbGYpOgogICAgICAgICBzZWxmLmJvb3RfZmlybXdhcmUoKQogCiAKK0Bza2lw
VW50cnVzdGVkVGVzdCgpCitjbGFzcyBTbTg5NTBBZHNwRmlybXdhcmVUZXN0KFFjb21Ec3BGaXJt
d2FyZVRlc3QpOgorICAgIE1BQ0hJTkUgPSAnc204OTUwLWFkc3AnCisgICAgIyBQaW5uZWQgdG8g
dGhlIGxpbnV4LWZpcm13YXJlIGNvbW1pdCB0aGF0IGhhcyB0aGlzIGltYWdlCisgICAgQVNTRVRf
RklSTVdBUkUgPSBBc3NldCgKKyAgICAgICAgJ2h0dHBzOi8vZ2l0bGFiLmNvbS9rZXJuZWwtZmly
bXdhcmUvbGludXgtZmlybXdhcmUvLS9yYXcvJworICAgICAgICAnN2QzMmYyYWU2YmU1YjcyODEz
MDVmNTM0ODQxZTc1ZWVlYzMzZWJlMi9xY29tL21haWxpL2Fkc3AubWJuJywKKyAgICAgICAgJzE3
MTk5MWFjYjRjYzZjMDJmNGU1NmY5OWViM2U0NmJiNTAwMDMxZTU3NDI2OTY4YmNhZGRkOTJmNTI1
MTg2MTMnKQorICAgIEFTU0VUX0RFVklDRV9UUkVFID0gQXNzZXQoCisgICAgICAgICdodHRwczov
L2dpdGxhYi5jb20va2VybmVsLWZpcm13YXJlL2xpbnV4LWZpcm13YXJlLy0vcmF3LycKKyAgICAg
ICAgJzdkMzJmMmFlNmJlNWI3MjgxMzA1ZjUzNDg0MWU3NWVlZWMzM2ViZTIvcWNvbS9tYWlsaS9h
ZHNwX2R0Yi5tYm4nLAorICAgICAgICAnNDk1OGE5ODdlNjM3YTk3ZjE3MDBkMzRjNTQ4ZTNhMzdj
YjhjOGQwNzU4Nzk4MjJhN2EwYmFlMzFlNmI0MmQzMycpCisKKyAgICBkZWYgdGVzdF9zbTg5NTBf
YWRzcF9maXJtd2FyZShzZWxmKToKKyAgICAgICAgc2VsZi5ib290X2Zpcm13YXJlKCkKKworCiBA
c2tpcFVudHJ1c3RlZFRlc3QoKQogY2xhc3MgU204OTc1QWRzcEZpcm13YXJlVGVzdChRY29tRHNw
RmlybXdhcmVUZXN0KToKICAgICBNQUNISU5FID0gJ3NtODk3NS1hZHNwJwotLSAKMi4zNC4xCgo=

