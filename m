Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023F5606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 14:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ELgahpSR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sLYNHnCo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhp04-000432-Qs; Sun, 27 Dec 2026 09:13:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xhp03-000422-1O
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 09:13:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xhp01-0000IZ-DN
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 09:13:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798380804;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=BiVB0taEqwyO82jGNSVt6psi+sGNGD0nt2mmnw/abFw=;
 b=ELgahpSRxF9j5i+pMlrG3iNEO/xZxEh66moJeZsv8Mg497LNeOtIdNgvmasE+7m+K/pbvr
 Uh7goEFsREAqS2tEdpXHs9KR10eMAGweY22zlFMSVAcD6Ni6XT/aq9gtGRHrhuk3E5vdS0
 YQCf36fuWnKNEcmhd1fK07xSl3bJbHQ=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-QXRpu6XUMmCcMSMD90yMlQ-1; Sun, 27 Dec 2026 14:13:22 +0000
X-MC-Unique: QXRpu6XUMmCcMSMD90yMlQ-1
X-Mimecast-MFC-AGG-ID: QXRpu6XUMmCcMSMD90yMlQ_1798380801
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bdbc44a234so38387425e9.3
 for <qemu-devel@nongnu.org>; Sun, 27 Dec 2026 06:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798380801; x=1798985601; darn=nongnu.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BiVB0taEqwyO82jGNSVt6psi+sGNGD0nt2mmnw/abFw=;
 b=sLYNHnCoiZul6vy/Zk6WYTEW4EiXqLbPlsxanZcd78EohuE246UurM27GHmKybQOea
 NILHeyqwo8mU9PZO4YaaxqptZqv7ms299zvxEGpu30lT3j88I+3AWk0NSp7yO2aNd9Vl
 vEyJv0e/BlR/OwXqoGRtM5eUz8uj7xfQ8EdHdxyG8cJC4T65lx0UhsCIBH+9qQYfnuK8
 iH3jZtdP1bib14bFGubbjD5gzlhshOPW6u0DVCDXj9/S6xtionk+crS1IvWjYZQh5tA2
 wzLO+i9I/yaqXA9nZRVFUUMTQSJgOJbxqh8MFHSURcbKLi8H087jPGjb7m+zOZWc675x
 MPtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380801; x=1798985601;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BiVB0taEqwyO82jGNSVt6psi+sGNGD0nt2mmnw/abFw=;
 b=XWSE6q6V8wb7szaiMy4aRSchmxpN4GTpsKUiBpyWPPPYeeIuzLoUL1NrQ4Kg5WWLJ+
 5f2z4E8tq1Y+I9/B7D6qpdNZgBOL2a9EnZLhLCOXQ/YVW3WynRNBObu2eKpRZfaN/JBF
 VLJz+quKBcZorvdCgWTRMkKIreqVNMafIfLyUO7577MqVEj5BoVR7nIl9vfJmdiaWdxo
 1JEYwoIzSRGNPoeJ7mtcT1FiJTtTpKQX7FQZG404GPNZtg4luYOchO3P84rhSwBvVvu0
 WWVQmT5/NyMpq1j5TxMJGf6DrbPBfXVAWxsZvCreGbr+JWF700T3/FceY/jxTSavqIIz
 jHNQ==
X-Gm-Message-State: AB4q+uFBbo/kQSCasT6JxnThjEUPKKtPb9gGiRaDwLKfQ0vEDx79mYy7
 I2gjt7MtFtAWpZYTSTi81LIsF/fwrPzNlnCwYVftWcqhxtlNVbjaB6LKE/ucrxJbhlqVrPXIN7r
 teZ6ufSFwB3lj3aSqg+CRd9yMAAubb+BeZ941Yfk0ZgKeb0NYgxYtmNbEB6MVVi3KTCkkeKJgNT
 +m6iXtZHdeDDG6dpzgR+MausBwRP6g6sB/Eg==
X-Gm-Gg: AZFdTZeqgbB7K2/CXVHDFT9mRCzqpvOtH2MfijNGaNiRFqIPkYTL31eseubQSrvzKD/
 YXABwcd0UXR2HxkCK6Zi7QKlyx4kbDCIj2Zj9fq3ld+RnqChyku1DfPaHvrCE4r6Jyme4Ov+TFn
 vcD+Zb8PK8y6nphbd5XBD47fodKuRZyNCpUpCPnyZL2Iv799WHiicm8lmqmWE92BTsPY2bcFZB7
 0crZRBTL4S5DTYSCKxoCBuHFWUrV1lF9L3jkSoJdpB8hNIGegMuAjU8N6edWs/u/g42Pr0HpY4b
 Iq6nkOyrwNN2piq/AEu6y1vIm/ou8sSaTiVOhmUbAiGbiEOIW0c72WM7hqBhJ3i9UtUVR3BCSzx
 VgTVDBpdNjlLjnI7guhSlD4LbOo8PNkdpGO6RkjInwyTzkuO5uaoMIw==
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id
 5b1f17b1804b1-4bdcf8a16f6mr210144155e9.17.1798380801112; 
 Sun, 27 Dec 2026 06:13:21 -0800 (PST)
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id
 5b1f17b1804b1-4bdcf8a16f6mr210143845e9.17.1798380800468; 
 Sun, 27 Dec 2026 06:13:20 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm589498545e9.15.2026.12.27.06.13.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:13:19 -0800 (PST)
Date: Sun, 27 Dec 2026 09:13:16 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Cc: RichardHendersonrichard.henderson@linaro.org,
 IlyaLeoshkevichiii@linux.ibm.com, DavidHildenbranddavid@kernel.org,
 qemu-s390x@nongnu.org, CorneliaHuckcohuck@redhat.com,
 EricFarmanfarman@linux.ibm.com, MatthewRosatomjrosato@linux.ibm.com
Subject: s390: KVM support in TCG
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
Message-ID: <20261227141316.tpTHMcFZv7wISkXo9Xgq2XqCgAlKAbnxuuy9SwD8gSk@z>

Season's greetings!

So, I wanted to test kvm s390 support, and had no hardware. What
to do but vibe code hardware support in QEMU TCG, then boot linux with kvm
within that?  I did just that, and L2 QEMU boots L2 linux to shell
within kvm and seems stable so far, I am using it for my testing.
KVM unit tests pass, too.

If someone else has the same need, the patches are here:

https://git.kernel.org/pub/scm/virt/kvm/mst/qemu.git/log/?h=kvm-tcg/s390x

What works:
- nested kvm within tcg
- pci
- vfio

Question to maintainers: is there interest in upstreaming it?  According
to the new QEMU policy, I'm supposed to get maintainer commitment before
working on it since it's LLM generated.  Naturally, I'll review myself
before posting.

If no one wants to look at 1.8K lines of LLM generated code, I
understand, and that's ok too.

Thanks!

-- 
MST

