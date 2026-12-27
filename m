Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A1A606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 13:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BFwTQQB4;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RKv+TmVq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhoFx-00038d-DP; Sun, 27 Dec 2026 08:25:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xhoFw-00038V-7g
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 08:25:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xhoFu-0005cN-IT
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 08:25:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798377944;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=JLDc1E/KRrTjlGgqxy3aA2ortTEWubjcdXBVHLTdI2g=;
 b=BFwTQQB43UGwIxyVaLuNJrnufqxGU2oQGhpmhX6EW2ffKJV/yil11kBAzGI8GSl1Axz6kQ
 f3ADMvPKQTiyuHeRJ30GhrdwArXxuSAXF53Yw+VdIlkVavw3Yhe8goJbrbrGQlg5w262L1
 sHMGVGcsjmYC9Jsc5OSUHc1VZT/csYU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-530-xo6nYfxtPxWec9MROi5_AQ-1; Sun, 27 Dec 2026 13:25:42 +0000
X-MC-Unique: xo6nYfxtPxWec9MROi5_AQ-1
X-Mimecast-MFC-AGG-ID: xo6nYfxtPxWec9MROi5_AQ_1798377941
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bdbc44a234so38269195e9.3
 for <qemu-devel@nongnu.org>; Sun, 27 Dec 2026 05:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798377941; x=1798982741; darn=nongnu.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JLDc1E/KRrTjlGgqxy3aA2ortTEWubjcdXBVHLTdI2g=;
 b=RKv+TmVq68odxcTtF+eio1oLUFUUkP5BPUjzjFAArNFJo+UwmxYcJ3u99h6np4SXlE
 afSnhX8vKSFsXaaxOfwEETI1glwSJjykduOHwdHxvXllb4/0XH37YoQbNfsQie//DYCY
 Og8ezb8cmiOfwwIXtYSsvZtBw0r1J05Y6zpZwvC5mmQGNrAi/QXTR5XmfIrk02Mou3Aj
 F/A8kfo9WyxMZP8iV+bwE5SjVe4JpcPQh5slkLH14GFY+0ICGhP+AOpC0oy4BGZjzro/
 bGovEPoK/9ERyCc3gPQ5vx7KbG5lkPsFbdKeAfKE+bzsiIA9L/vGlgFe4hWZT2FN+ILD
 J4pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798377941; x=1798982741;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JLDc1E/KRrTjlGgqxy3aA2ortTEWubjcdXBVHLTdI2g=;
 b=dPKJeC/ivuBlxsikksLACpw54PIyp0dGEOk1DkfDo1BuP7yKl1TKe3uIfKLTtw7Exh
 V8XH+KUUo1COw73cQbISdKXrpT9CyK4wiY2OfpLm2icHBWNSo8vOw19hZ80HE/Uztzzv
 28QAOXWW5q5ApIYHP+no45vVmcOsPFJcA27YnEf0GcmdlHcF+YKjYs0A2DV0SLTREdkW
 v1MzFm2iumOQ92X0mSgrbT+AeU/CrgqDxpjyZCuF273yRk+Zu1cMmPQBkyB4Sq4LRibD
 pv5QuAAxXYqf2O9WhVa7M8TknfqPWXiXg8renZqC9ZIDey/XY1nJEp4lZGtcShXpDw4s
 B6FQ==
X-Gm-Message-State: AB4q+uHmCPdg63JLxac/O1Kt3qv+x8E+4tOli0oBRXFcmBh560VVDQlq
 4os5wnzu02sBJfuHR3cD5PGl3BV7Ffg3W/zL0A9mSASX3Hu9zRA+GKZCef5zkt7+606FfnKh670
 H03X5j+eyjceCq6dQ9bIiekcVaU9GOuxxD2R13/U6KWi33p/S9YnKQLTYcNw8kHS6ZZ68mZ7vT/
 n0OQ9kWXSoDPQaUE4Czum0VxroWT3juovdUA==
X-Gm-Gg: AZFdTZfSSCSWFLSPlISGnfyk5CJCLhLJH8MgBcslH/LUruLv2QD/cSVJwVu/OJuFOEA
 MxHptxf/XIZxO4WS3iooEw3xTckQC9Y2uLg5eOT/Ak/Tpx5XKmXReodr8V19fTEMaTs/xGiiQZD
 orsOKi4yff0sFzZ0+e1A/SGAH7Ra8t0XwUfV8t13ZzOI+ByiflNHDWGGMo+Y57/ov8GUjBIqrxM
 1Mi7JYJL6ctkWsN9oVpSYOwceA34J0GkfH/G03P/79aIxijDt5cLzG580VQlL3/Yyg1Gtf1bsQE
 9TIPmuCN37iG5pkEY44ddaylwIy/MzF2msV2bOhVj1KdOXvO+d6bWL3sNToN6lTuZUjwpzLO2Q5
 PgEfAJAg1XEx7gcG2IQiWbsXWJCPHlK4kADTUxlHYd1KZRexKA/Fgrg==
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bdcf8bffccmr278359845e9.33.1798377940780; 
 Sun, 27 Dec 2026 05:25:40 -0800 (PST)
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bdcf8bffccmr278359435e9.33.1798377940226; 
 Sun, 27 Dec 2026 05:25:40 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm636786635e9.5.2026.12.27.05.25.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 05:25:39 -0800 (PST)
Date: Sun, 27 Dec 2026 08:25:36 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Cc: SongGao17746591750@163.com, BiboMaomaobibo@loongson.cn,
 XianglaiLilixianglai@loongson.cn, JiaxunYangjiaxun.yang@flygoat.com,
 TianruiZhaozhaotianrui@loongson.cn, HuacaiChenchenhuacai@kernel.org
Subject: loongarch64: KVM support in TCG
Message-ID: <20261227081507-mutt-send-email-mst@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.779,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Season's greetings!

So, I wanted to test kvm loongarch64 support, and had no hardware. What
to do but vibe code LVZ support in QEMU TCG, then boot linux with kvm
within that?  I did just that, and L2 QEMU it boots L2 linux to shell
within kvm and seems stable so far, I am using it for my testing.
KVM unit tests pass, too.

If someone else has the same need, the patch is here:

https://git.kernel.org/pub/scm/virt/kvm/mst/qemu.git/log/?h=kvm-tcg/loongarch64

Question to maintainers: is there interest in upstreaming it?  According
to the new QEMU policy, I'm supposed to get maintainer commitment before
working on it since it's LLM generated.  Naturally, I'll review myself
before posting.

If no one wants to look at 1.5K lines of LLM generated code, I
understand, and that's ok too.

Thanks!

-- 
MST

