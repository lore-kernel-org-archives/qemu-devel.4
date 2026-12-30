Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6652E606A697
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W2iaELPX;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rMIW9ifv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xivUy-0001ud-Ca; Wed, 30 Dec 2026 10:21:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xivUl-0001tV-2K
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:21:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xivUh-0007u6-Aw
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:21:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798644095;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=W9rf0dCjGg9y+mt6P5UB+t/U7hi9LDSuMXdd0tVBBXk=;
 b=W2iaELPXs+p5b3qUVUWzWKYhJX0vGH/NY58XNQBQTWHNr8X33HgA8VYSWh5YPYOvHH87jd
 NEl3VtE+/OaHF0q/kU04m6J/4gBtUaIhY882pJugucPQOva2PidIZzJSlAyfVBmzkAfoza
 8WRDOjAQu5bh6dhDpn4y6Z0yQta9bSc=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-619-V_eqSkouMKySZBIP4Hqisg-1; Wed, 30 Dec 2026 15:21:33 +0000
X-MC-Unique: V_eqSkouMKySZBIP4Hqisg-1
X-Mimecast-MFC-AGG-ID: V_eqSkouMKySZBIP4Hqisg_1798644092
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b5dd3ea77eso5938737a91.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 07:21:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798644092; cv=none;
 d=google.com; s=arc-20260327;
 b=b32kqVv+sVz21ekG+8hhpMVyNjCQl3SqcH9Dm2oAc6azJJOQpbYMj4kTsk6/nv0tOO
 AhkKpYAUBD/amlQWVYirVZ9dYdnmLbvQad9kZMnv+/pjW0wMne64qKu4wSLcZXNYUa3/
 IRbHdyLE2yfz0ns+gwYewtLQE/OMZFahrDpagD9oBrMGL1WCEqbmYb4CS/+PVkhJyUoM
 834BeOBkRKKJt4Mssg5QrxnlGfjWqgBspAhSEcOpTAx0SuWiPLE4EOBb9wpWs5fkAVVJ
 NVmAHPY3r0WNW0ioYwBIfCJBh1K3nHRo98u09A8a+MoNLt3ei2Bu4m/kwRo5mi0jF31F
 ogng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=W9rf0dCjGg9y+mt6P5UB+t/U7hi9LDSuMXdd0tVBBXk=;
 fh=VERklHCt8S/L0c4ALzTW4t5I9bn3S8AVXK+aFM6HWE4=;
 b=hcEJqhC7W56YzyQRgr5aGP70MPW1ZWi6qve4rmb1rJkj0fIGebYB2xZjUCUNM/Mt+P
 8kB5pNEEq6WsquqXr8dbjTTUm1JixeJdbL2NL2kzOcjU6euayYhbeXZA4TkpeXLgKNE5
 usG4jJuIEIEbtZBKTVbwtGifJGR4JSHuM0obLm5mFqDRXeAB/4b/mu/tVFDglhRiXltR
 7D95i68vh+Pqit69rrEkpzt7n54wHuw6zAxyHcGGh/ohm2ZTHXDFOy8zw7/GGJ8p5Jlb
 9uPUv58KDyX9EF4zOuUAi7OYBuHfJMXTXd0Ff83+t2k7JFysX2m6Zb6S5dM8V3a3v+YL
 +x/g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798644092; x=1799248892; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W9rf0dCjGg9y+mt6P5UB+t/U7hi9LDSuMXdd0tVBBXk=;
 b=rMIW9ifvFaFepBHzrQ9XzpvawTYesY6QFsDXAKwsB7kyGv/KxfxsHcOM6qRRXn1Sro
 1toClRNjKIsJeKGIaeTtgPiJ+abn61Ggf3mxaNP6rlt6fd26T6qe10SPqxskhH+AKION
 MrDtVuwXM/JevNISotWhO5t7qOhyW2Jn2quizFvBTQsLtiGaaCqetP6ldgS1VXbDS0Zo
 b1dY9PqXnI4sURE/DIRp3eDdyZ4QtYeuCyqaAB1mm/9O5az9Su5ADE3AyFg0Su4SxHH7
 G9sMRR1UvpPomRCJpCG6eCN2IfA8FZmLGFP9O2KOomcAtcZ1ibH8wUyyOJOgGUb0W6MU
 iXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798644092; x=1799248892;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W9rf0dCjGg9y+mt6P5UB+t/U7hi9LDSuMXdd0tVBBXk=;
 b=rqGFqa0ncKxLoC6JcO2jT/LN+p0okkpnaTJa7JE92G4Rz7dX2yaIEUbq0k6929T+YF
 n9yfHD3pnVviXJAaIrOU7odOaVsVABB8Q4ONfPUgBwiMfIDMTG1bT72z6/0s6RH8yi3+
 CF+R861EXMpQsO4ELRTlrpIsIrkTjwwudok+3in0spACDJ2/0uPvpUYNRrw9mJR1yLEK
 2dwX1ODPNxlDSRtWKkZLLvlAQ250I+ViMLPTmj/SDL3uFQCeH42kApnbVZ2NUmUe7n5J
 5CBb2Uxg8XchbpMRtv8o08CsVDVwLzcdx8JkYikSRPgcEWCj6KfeyKS823/RmN7sX7dY
 Dh5w==
X-Gm-Message-State: AB4q+uFsIAlNt/dOliMWAwFuX+ZVdiZ4fGA3J/BYfcuovv7HmbxD2rfG
 NLmjQ6zTQapCygtj4Cdjl/60rAQvJIYFm+ZwI3iksICZrjjaCB/WQT41xVZ4rQld9BfQQNx3ds5
 dmnlcsTMi9pphMDbceWCmqLUA/LU0KfJulca1GKL8BD9k2fgDb2Q2eiuc6nF1y0I2cvqSCeHKQS
 0PH54ZbyKhKL5rfzc0n30QSgzDxvAVc9Y=
X-Gm-Gg: AZFdTZcJY9vONuDe3TWxaAZthBCac/MdR1Yl8dbojfEMT8TT87ba1iaiy3QJnRd7Vpi
 +Hjr+8uJtJLRM9M60hT84QxAG6h3gFAwlxakNTCQKOwZbsCRjchtgiUUOyYpCL+hCvTu0Rs2cdj
 ctSzeE9oZNtPlwdAUTu+5bppQ9mw4A3h9yqeljXAlFPfLbfW7EJgf8RpSG+FN0mFV32JkQ0woLY
 uJtXAsWkeKttEtfbbBlEujDRo3QUeIcdOsxXH8s8nsC00iaZIFiB+f0sEe80/Yk0hMlmWevBMoX
 t33QtUDcW3osFw7J++21K8sA0V9RXW4=
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id
 98e67ed59e1d1-3bbf0e97f6amr12557053a91.25.1798644092021; 
 Wed, 30 Dec 2026 07:21:32 -0800 (PST)
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id
 98e67ed59e1d1-3bbf0e97f6amr12557034a91.25.1798644091426; Wed, 30 Dec 2026
 07:21:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230072735.35543-1-haoyucheng2000@gmail.com>
In-Reply-To: <20261230072735.35543-1-haoyucheng2000@gmail.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Wed, 30 Dec 2026 16:21:21 +0100
X-Gm-Features: Aa3M54pQcIHQJ-JBfaLwqd3cEYumI0APtOF4RStTSt8-VNCPfy0xZWMQ6CL_cwA
Message-ID: <CABgObfZ2gPfzvhFe6PCF1VpOwiNrVDFiNQSojkbijd-WRbV+9w@mail.gmail.com>
Subject: Re: [PATCH] Refactor Makefile: restore arch, helper, and tool targets
 information in 'make help'
To: Haoyu Cheng <haoyucheng2000@gmail.com>
Cc: qemu-devel <qemu-devel@nongnu.org>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Content-Type: multipart/alternative; boundary="00000000000025be5d0663db761b"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000025be5d0663db761b
Content-Type: text/plain; charset="UTF-8"

Il mer 30 dic 2026, 08:27 Haoyu Cheng <haoyucheng2000@gmail.com> ha scritto:

> After the Meson transition, 'make help' no
> longer lists architecture, helper, or tool targets.
>
> Restore these three sections in Makefile using the post-Meson target:
> 1.  derive system, fuzzer, and user-mode targets from $(TARGET_DIRS)
>

This would be okay, but the rest is not maintainable; new binaries would be
missed in the list. You can perhaps figure out a way to extract those from
meson's introspection data.

2. list active helper and tool targets (including subdir paths and qemu-ga).
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/227
> AI-used-for: code
>

Using AI for code doesn't exempt you from figuring out whether your
solution makes sense and is maintainable. AI is good at doing stuff
mindlessly, but not all tasks can be done mindlessly.

Paolo

Signed-off-by: Haoyu Cheng <haoyucheng2000@gmail.com>
> ---
>  Makefile | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 53 insertions(+)
>
> diff --git a/Makefile b/Makefile
> index 9dda1b3c89..b15769323b 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -288,6 +288,45 @@ include $(SRC_PATH)/tests/vm/Makefile.include
>  print-help-run = printf "  %-30s - %s\\n" "$1" "$2"
>  print-help = @$(call print-help-run,$1,$2)
>
> +help-arch-targets = \
> +       $(foreach t, $(TARGET_DIRS), \
> +         $(if $(filter %-softmmu, $(t)), \
> +           $(foreach b, $(filter $(patsubst
> %-softmmu,qemu-system-%$(EXESUF),$(t)), $(ninja-targets)), \
> +             $(call print-help-run,$(b),Build for $(t));) \
> +           $(foreach b, $(filter $(patsubst
> %-softmmu,qemu-system-%w$(EXESUF),$(t)), $(ninja-targets)), \
> +             $(call print-help-run,$(b),Build for $(t) (Windows GUI));) \
> +           $(foreach b, $(filter $(patsubst
> %-softmmu,qemu-fuzz-%$(EXESUF),$(t)), $(ninja-targets)), \
> +             $(call print-help-run,$(b),Build fuzzer for $(t));), \
> +           $(foreach b, $(filter $(patsubst
> %-bsd-user,qemu-%$(EXESUF),$(patsubst %-linux-user,qemu-%$(EXESUF),$(t))),
> $(ninja-targets)), \
> +             $(call print-help-run,$(b),Build for $(t));)))
> +
> +help-helper-targets = $(strip \
> +       $(foreach t, \
> +         qemu-bridge-helper$(EXESUF) \
> +         qemu-pr-helper$(EXESUF) \
> +         qemu-vmsr-helper$(EXESUF) \
> +         contrib/vhost-user-blk/vhost-user-blk$(EXESUF) \
> +         contrib/vhost-user-bridge/vhost-user-bridge$(EXESUF) \
> +         contrib/vhost-user-gpu/vhost-user-gpu$(EXESUF) \
> +         contrib/vhost-user-input/vhost-user-input$(EXESUF) \
> +         contrib/vhost-user-scsi/vhost-user-scsi$(EXESUF), \
> +         $(filter $(t), $(ninja-targets))))
> +
> +help-tool-targets = $(strip \
> +       $(foreach t, \
> +         qemu-ga \
> +         qemu-keymap$(EXESUF) \
> +         contrib/elf2dmp/elf2dmp$(EXESUF) \
> +         contrib/ivshmem-client/ivshmem-client$(EXESUF) \
> +         contrib/ivshmem-server/ivshmem-server$(EXESUF) \
> +         qemu-nbd$(EXESUF) \
> +         storage-daemon/qemu-storage-daemon$(EXESUF) \
> +         qemu-img$(EXESUF) \
> +         qemu-io$(EXESUF) \
> +         qemu-edid$(EXESUF) \
> +         tools/qemu-vnc/qemu-vnc$(EXESUF), \
> +         $(filter $(t), $(ninja-targets))))
> +
>  .PHONY: update-linux-vdso
>  update-linux-vdso:
>         @for m in $(SRC_PATH)/linux-user/*/Makefile.vdso; do \
> @@ -305,6 +344,20 @@ help:
>         $(call print-help,cscope,Generate cscope index)
>         $(call print-help,sparse,Run sparse on the QEMU source)
>         @echo  ''
> +       @$(if $(strip $(help-arch-targets)), \
> +               echo 'Architecture specific targets:'; \
> +               $(help-arch-targets) \
> +               echo '')
> +       @$(if $(help-helper-targets), \
> +               echo 'Helper targets:'; \
> +               $(foreach t, $(help-helper-targets), \
> +               $(call print-help-run,$(t),Build $(notdir
> $(t:%$(EXESUF)=%)));) \
> +               echo '')
> +       @$(if $(help-tool-targets), \
> +               echo 'Tools targets:'; \
> +               $(foreach t, $(help-tool-targets), \
> +               $(call print-help-run,$(t),Build $(notdir
> $(t:%$(EXESUF)=%)) tool);) \
> +               echo '')
>         @echo  'Cleaning targets:'
>         $(call print-help,clean,Remove most generated files but keep the
> config)
>         $(call print-help,distclean,Remove all generated files)
> --
> 2.54.0 (Apple Git-157)
>
>
>

--00000000000025be5d0663db761b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Il mer 30 dic 2026, 08:27 Haoyu =
Cheng &lt;<a href=3D"mailto:haoyucheng2000@gmail.com">haoyucheng2000@gmail.=
com</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">After the Meson transition, &#39;make help&#39; no<br>
longer lists architecture, helper, or tool targets.<br>
<br>
Restore these three sections in Makefile using the post-Meson target:<br>
1.=C2=A0 derive system, fuzzer, and user-mode targets from $(TARGET_DIRS)<b=
r></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Th=
is would be okay, but the rest is not maintainable; new binaries would be m=
issed in the list. You can perhaps figure out a way to extract those from m=
eson&#39;s introspection data.</div><div dir=3D"auto"><br></div><div dir=3D=
"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">
2. list active helper and tool targets (including subdir paths and qemu-ga)=
.<br>
<br>
Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/issues/227" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://gitlab.com/qemu-projec=
t/qemu/-/issues/227</a><br>
AI-used-for: code<br></blockquote></div></div><div dir=3D"auto"><br></div><=
div dir=3D"auto">Using AI for code doesn&#39;t exempt you from figuring out=
 whether your solution makes sense and is maintainable. AI is good at doing=
 stuff mindlessly, but not all tasks can be done mindlessly.=C2=A0</div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">Paolo</div><div dir=3D"auto"><br=
></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">
Signed-off-by: Haoyu Cheng &lt;<a href=3D"mailto:haoyucheng2000@gmail.com" =
target=3D"_blank" rel=3D"noreferrer">haoyucheng2000@gmail.com</a>&gt;<br>
---<br>
=C2=A0Makefile | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++<b=
r>
=C2=A01 file changed, 53 insertions(+)<br>
<br>
diff --git a/Makefile b/Makefile<br>
index 9dda1b3c89..b15769323b 100644<br>
--- a/Makefile<br>
+++ b/Makefile<br>
@@ -288,6 +288,45 @@ include $(SRC_PATH)/tests/vm/Makefile.include<br>
=C2=A0print-help-run =3D printf &quot;=C2=A0 %-30s - %s\\n&quot; &quot;$1&q=
uot; &quot;$2&quot;<br>
=C2=A0print-help =3D @$(call print-help-run,$1,$2)<br>
<br>
+help-arch-targets =3D \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach t, $(TARGET_DIRS), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(if $(filter %-softmmu, $(t)), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach b, $(filter $(patsubst =
%-softmmu,qemu-system-%$(EXESUF),$(t)), $(ninja-targets)), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(call print-help-run,$(b)=
,Build for $(t));) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach b, $(filter $(patsubst =
%-softmmu,qemu-system-%w$(EXESUF),$(t)), $(ninja-targets)), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(call print-help-run,$(b)=
,Build for $(t) (Windows GUI));) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach b, $(filter $(patsubst =
%-softmmu,qemu-fuzz-%$(EXESUF),$(t)), $(ninja-targets)), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(call print-help-run,$(b)=
,Build fuzzer for $(t));), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach b, $(filter $(patsubst =
%-bsd-user,qemu-%$(EXESUF),$(patsubst %-linux-user,qemu-%$(EXESUF),$(t))), =
$(ninja-targets)), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(call print-help-run,$(b)=
,Build for $(t));)))<br>
+<br>
+help-helper-targets =3D $(strip \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach t, \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-bridge-helper$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-pr-helper$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-vmsr-helper$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/vhost-user-blk/vhost-user-blk$(E=
XESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/vhost-user-bridge/vhost-user-bri=
dge$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/vhost-user-gpu/vhost-user-gpu$(E=
XESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/vhost-user-input/vhost-user-inpu=
t$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/vhost-user-scsi/vhost-user-scsi$=
(EXESUF), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(filter $(t), $(ninja-targets))))<br>
+<br>
+help-tool-targets =3D $(strip \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach t, \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-ga \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-keymap$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/elf2dmp/elf2dmp$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/ivshmem-client/ivshmem-client$(E=
XESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contrib/ivshmem-server/ivshmem-server$(E=
XESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-nbd$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0storage-daemon/qemu-storage-daemon$(EXES=
UF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-img$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-io$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0qemu-edid$(EXESUF) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tools/qemu-vnc/qemu-vnc$(EXESUF), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(filter $(t), $(ninja-targets))))<br>
+<br>
=C2=A0.PHONY: update-linux-vdso<br>
=C2=A0update-linux-vdso:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 @for m in $(SRC_PATH)/linux-user/*/Makefile.vds=
o; do \<br>
@@ -305,6 +344,20 @@ help:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call print-help,cscope,Generate cscope index)=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call print-help,sparse,Run sparse on the QEMU=
 source)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 @echo=C2=A0 &#39;&#39;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0@$(if $(strip $(help-arch-targets)), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &#39;Architect=
ure specific targets:&#39;; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(help-arch-targets=
) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &#39;&#39;)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0@$(if $(help-helper-targets), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &#39;Helper ta=
rgets:&#39;; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach t, $(help=
-helper-targets), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(call print-help-r=
un,$(t),Build $(notdir $(t:%$(EXESUF)=3D%)));) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &#39;&#39;)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0@$(if $(help-tool-targets), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &#39;Tools tar=
gets:&#39;; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(foreach t, $(help=
-tool-targets), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(call print-help-r=
un,$(t),Build $(notdir $(t:%$(EXESUF)=3D%)) tool);) \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &#39;&#39;)<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 @echo=C2=A0 &#39;Cleaning targets:&#39;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call print-help,clean,Remove most generated f=
iles but keep the config)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call print-help,distclean,Remove all generate=
d files)<br>
-- <br>
2.54.0 (Apple Git-157)<br>
<br>
<br>
</blockquote></div></div></div>

--00000000000025be5d0663db761b--

