Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73414606A688
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXcKDvmj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfu50-0000ul-0b; Tue, 22 Dec 2026 02:14:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangckid@gmail.com>)
 id 1xfu4x-0000u1-UJ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:14:36 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangckid@gmail.com>)
 id 1xfu4v-0000EU-Ic
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:14:35 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c56b64846dbso97925766b.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 23:14:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797923670; cv=none;
 d=google.com; s=arc-20260327;
 b=i/Fwr2VREeGZG/Mpe6mWymPfj8B3gptuHlkIrnTNLLtH+XE0dF4vaejTNcTHmPT/ru
 t6FEsLjKcjZAEKPhqMtNjKXxhFWrPLyWHnCrKgZqWIsKB7FNuRJwj7/vOca2zvaW2zdr
 /N+zt/wb5ZHNsna6OktXTYCLozL96QbUlnf+3acAQF8c2WOdYi9sOIbkesVKtJOMherf
 hb5v0Ua2jOnyCRn6e0ab7Ym/yePmhFx0g0i5xCJq8oOY34KT7+Npx+KD3a/JlUEdcmcN
 PVcHPRQVIauNph8mJ9ugvdI4UXouG34TfeAQayZoQZ9BP1qh7BTw+ZLPZ0YLA6hZddjd
 08hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JS8YeiKsXWx/M1hl7Bofu6StctlbFLyxPNd0dcE/qm0=;
 fh=RIU6hK6ph/dXYEvSKY8KMOWre7hVMRALvhzFEYA/Exo=;
 b=j8xWhLPWIvu4XeIHViEmR8VHFkrith/FU1jHPobKjIk7ELundQk18BTuHoY0pY15yl
 TGvhNF41IJtSiaT3eNQdjHJR0AaaYw9B52YyVuxISSB2xz95GAKptzA/PvhngfuO7TZ0
 3z6c3wq/YDdAUrQGTjEVSX5GeEy6PE6fq9gcdFkrTPedKVLJtPLYinGXDSjPY0ypjRGg
 G2uJDBfdRKCk34IqBjTcvyjmJCZrNw543QQe49NtvHBAP/mEPDbS6vWz277yqQ6EekT3
 UPpt/b/U9M0QAUTyiEpuIMXHKcPtXCDMkFdwlx9dBFtzMfa4LUwCk+p0OHxQSe35XrbS
 rVXQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797923670; x=1798528470; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JS8YeiKsXWx/M1hl7Bofu6StctlbFLyxPNd0dcE/qm0=;
 b=JXcKDvmjePbFcyOvsJjtukMCmBkKD2A6YvMwwvDJwuve+2aQ3+C3cGhEFmx4g4Exly
 z/MaR5OJTvIJFXufdPWzf3t/V9UINvHOvBLdliPIK3iorjuP+7VLeslOiSXlHEd8pmlB
 56AtOzWN8CJHk2PH8pVl/dI4kw9ohe44mvApzttHJMbYaFGVlnVbXdVlqkPJUcV/R6fy
 k54laA5ITwvZkZRANzSosxsEioY4RloTFWNJfoYGDQYxd/CqsxRoGszXnQkoh++SxDy5
 8ZGtPqbT6ULnLQDSjkfaRykks3SgWXRdTP9ocOO6aTtBvzb5zG6fgC9eI5ElC7SZ7dS3
 tQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797923670; x=1798528470;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JS8YeiKsXWx/M1hl7Bofu6StctlbFLyxPNd0dcE/qm0=;
 b=BA4ojCvStYKT5qKhf+52sSE4fTuthPlMB1iGlrQ2P1DEHXpNVziKROci2b4tweKE1A
 MSQBhD5Icdw5fusRvI7YdeQSNXGj5NXm3Uon4tqNb9ltsWgfqaJmZ+PkDafREbOf3fUX
 wu6dL9XlJo9rY86lQlmUvSH6y6WrdF1ORli6wK9tNcgzdsZLSVxlnMujD5wQ5hLhYvpg
 68opm4E4Kqi85cWfa6yqE5bSeKaqm9ZDmaTulYUKIZceB2+HwhypTlAv2M+JoA4rZm3g
 IyDqDHsJSs6BUeWrEoPITrT4vmUr640KLFAaOqe3AH8FDawoWne8uaAU6nEnHV5LuvL7
 YyyA==
X-Gm-Message-State: AB4q+uHRBiiLvlRAIa2HfOZEnIf+lUHO/m0rndhcOu8dm3KBqQhA39jY
 gR5p+XrjOCf6zdVnqDUlL6MUiIGvUMAhIPTMLB+lgzkI0mIMvtFkYOnm/+IzM6WDBm9Qa7LOL8U
 4WhxCC1hAYYcZqkh8kDz1RDnFN3li6Aw=
X-Gm-Gg: AZFdTZflC+/upLoxPGZaNhrYOR42XDwz0dbyOTLLsW9bY4a1J4crjZ6QJ1ba3Mu2wJy
 AtPA4ilZHKI3aBtRTf2EdcxcBs7cYkEcFtZX6lDBEa3yJg+b4mO1iEspQQ4WhTcpfOFyoBe7FOl
 SanCHRIdfD0BTd9Erkw+grmFtqADjsypOb67szBF/RagDQedEd+Etp6MF56MWcpfUj8keY7XfTR
 T8EVkhF/fl4JTauMhAgbXPPS14TIt10FBGEAKFKxiTL20DYO29X3TKo2JZXidpVAR216Xwv1VtR
 n15FZaL9S8Y3vzIeUIhQMEG6JiooclaJ94h+S2gOGRjG4eC89wCA4+W+zOOBzUfGi6MdKcFd+yh
 UwEPoVP+0mdofPcCnwr5XiRDWlCYjYSjT94wHtVfdrOxYGBB/39vL8THGLfUdxzCFDgNFH6sQwp
 FHyrNXHdkTJAwU1XbKMFe2VD++u8fjKmCIiRMOe0I=
X-Received: by 2002:a17:906:630c:b0:c59:a638:775b with SMTP id
 a640c23a62f3a-c59e126d839mr141260666b.8.1797923669924; Mon, 21 Dec 2026
 23:14:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-colo-compare-class-props-v2-1-5da27d9153bf@gmail.com>
 <CAK3tnvLJEno=SSvsFRxTOKE4v4FmsJo6GHZNXdZquT+xy43A-Q@mail.gmail.com>
In-Reply-To: <CAK3tnvLJEno=SSvsFRxTOKE4v4FmsJo6GHZNXdZquT+xy43A-Q@mail.gmail.com>
From: Zhang Chen <zhangckid@gmail.com>
Date: Tue, 22 Dec 2026 15:14:15 +0800
X-Gm-Features: Aa3M54p8H4d6CXiCylA3-XJdP2r9mcWDD1irUIBHx4PG2cSzxiViE5GfddCLedI
Message-ID: <CAK3tnvKrzoiRJnGp67PsasvQQsaE1x5oNZrjso8fUw=DgRwc0Q@mail.gmail.com>
Subject: Re: [PATCH v2] net/colo-compare: Convert object properties to class
 properties
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 Li Zhijian <lizhijian@fujitsu.com>
Content-Type: multipart/alternative; boundary="000000000000ade14a066333b97f"
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=zhangckid@gmail.com; helo=mail-ej1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ade14a066333b97f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 8 Dec 2026, 5:17=E2=80=AFpm Zhang Chen, <zhangckid@gmail.com> wrote=
:

> On Mon, Dec 7, 2026 at 5:08=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
> <aleszlucero@gmail.com> wrote:
> >
> > Instance-level property registration via object_property_add*() is
> > deprecated in favor of class-level registration in class_init (see
> > include/qom/object.h).
> >
> > Move all property registrations from colo_compare_init() to
> > colo_compare_class_init(), replacing the iothread link pointer with
> > offsetof(CompareState, iothread). Drop the now-redundant
> > colo_compare_init() callback as QOM zero-initializes instance state
> > (leaving vnet_hdr false by default).
> >
> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.c=
om>
>
> Reviewed-by: Zhang Chen <zhangckid@gmail.com>
>
> Hi Jason, could you pick this up through the net tree?
>
>
Hi Jason, Paolo, Daniel,

Gentle ping.

Jason, have you already queued this patch?

Paolo, since this is a straightforward QOM property conversion, would you
be willing to pick it up through your tree if Jason hasn't queued it yet?

I've reviewed and tested the change, and I'm happy for it to go through
either tree from the COLO Proxy side.

Thanks,
Chen


> Thanks,
> Chen
>
>
> > ---
> > Changes in v2:
> > - Drop redundant colo_compare_init() since QOM zero-initializes vnet_hd=
r
> (Zhang Chen)
> > - Link to v1:
> https://lore.kernel.org/qemu-devel/20261204-colo-compare-class-props-v1-1=
-e4c44a07c318@gmail.com
> >
> > To: qemu-devel@nongnu.org
> > Cc: Zhang Chen <zhangckid@gmail.com>
> > Cc: Li Zhijian <lizhijian@fujitsu.com>
> > Cc: Jason Wang <jasowangio@gmail.com>
> > ---
> >  net/colo-compare.c | 66
> ++++++++++++++++++++++++++----------------------------
> >  1 file changed, 32 insertions(+), 34 deletions(-)
> >
> > diff --git a/net/colo-compare.c b/net/colo-compare.c
> > index 9b04b28484..8d3e297c1e 100644
> > --- a/net/colo-compare.c
> > +++ b/net/colo-compare.c
> > @@ -1354,41 +1354,40 @@ static void colo_compare_class_init(ObjectClass
> *oc, const void *data)
> >      UserCreatableClass *ucc =3D USER_CREATABLE_CLASS(oc);
> >
> >      ucc->complete =3D colo_compare_complete;
> > -}
> > -
> > -static void colo_compare_init(Object *obj)
> > -{
> > -    CompareState *s =3D COLO_COMPARE(obj);
> >
> > -    object_property_add_str(obj, "primary_in",
> > -                            compare_get_pri_indev,
> compare_set_pri_indev);
> > -    object_property_add_str(obj, "secondary_in",
> > -                            compare_get_sec_indev,
> compare_set_sec_indev);
> > -    object_property_add_str(obj, "outdev",
> > -                            compare_get_outdev, compare_set_outdev);
> > -    object_property_add_link(obj, "iothread", TYPE_IOTHREAD,
> > -                            (Object **)&s->iothread,
> > -                            object_property_allow_set_link,
> > -                            OBJ_PROP_LINK_STRONG);
> > +    object_class_property_add_str(oc, "primary_in",
> > +                                  compare_get_pri_indev,
> compare_set_pri_indev);
> > +    object_class_property_add_str(oc, "secondary_in",
> > +                                  compare_get_sec_indev,
> compare_set_sec_indev);
> > +    object_class_property_add_str(oc, "outdev",
> > +                                  compare_get_outdev,
> compare_set_outdev);
> > +    object_class_property_add_link(oc, "iothread", TYPE_IOTHREAD,
> > +                                   offsetof(CompareState, iothread),
> > +                                   object_property_allow_set_link,
> > +                                   OBJ_PROP_LINK_STRONG);
> >      /* This parameter just for Xen COLO */
> > -    object_property_add_str(obj, "notify_dev",
> > -                            compare_get_notify_dev,
> compare_set_notify_dev);
> > -
> > -    object_property_add(obj, "compare_timeout", "uint64",
> &uint64_type_info,
> > -                        compare_get_timeout,
> > -                        compare_set_timeout, NULL, NULL);
> > -
> > -    object_property_add(obj, "expired_scan_cycle", "uint32",
> &uint32_type_info,
> > -                        compare_get_expired_scan_cycle,
> > -                        compare_set_expired_scan_cycle, NULL, NULL);
> > -
> > -    object_property_add(obj, "max_queue_size", "uint32",
> &uint32_type_info,
> > -                        get_max_queue_size,
> > -                        set_max_queue_size, NULL, NULL);
> > -
> > -    s->vnet_hdr =3D false;
> > -    object_property_add_bool(obj, "vnet_hdr_support",
> compare_get_vnet_hdr,
> > -                             compare_set_vnet_hdr);
> > +    object_class_property_add_str(oc, "notify_dev",
> > +                                  compare_get_notify_dev,
> > +                                  compare_set_notify_dev);
> > +
> > +    object_class_property_add(oc, "compare_timeout", "uint64",
> > +                              &uint64_type_info,
> > +                              compare_get_timeout,
> > +                              compare_set_timeout, NULL, NULL);
> > +
> > +    object_class_property_add(oc, "expired_scan_cycle", "uint32",
> > +                              &uint32_type_info,
> > +                              compare_get_expired_scan_cycle,
> > +                              compare_set_expired_scan_cycle, NULL,
> NULL);
> > +
> > +    object_class_property_add(oc, "max_queue_size", "uint32",
> > +                              &uint32_type_info,
> > +                              get_max_queue_size,
> > +                              set_max_queue_size, NULL, NULL);
> > +
> > +    object_class_property_add_bool(oc, "vnet_hdr_support",
> > +                                   compare_get_vnet_hdr,
> > +                                   compare_set_vnet_hdr);
> >  }
> >
> >  void colo_compare_cleanup(void)
> > @@ -1468,7 +1467,6 @@ static const TypeInfo colo_compare_info =3D {
> >      .name =3D TYPE_COLO_COMPARE,
> >      .parent =3D TYPE_OBJECT,
> >      .instance_size =3D sizeof(CompareState),
> > -    .instance_init =3D colo_compare_init,
> >      .instance_finalize =3D colo_compare_finalize,
> >      .class_size =3D sizeof(CompareClass),
> >      .class_init =3D colo_compare_class_init,
> >
> > ---
> > base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> > change-id: 20261204-colo-compare-class-props-3bfa37d9c32d
> >
> > Best regards,
> > --
> > Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> >
>

--000000000000ade14a066333b97f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, 8 Dec 2026, 5:17=E2=80=AFpm Zhang Chen, &lt;<a=
 href=3D"mailto:zhangckid@gmail.com" target=3D"_blank" rel=3D"noreferrer">z=
hangckid@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">O=
n Mon, Dec 7, 2026 at 5:08=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero<b=
r>
&lt;<a href=3D"mailto:aleszlucero@gmail.com" rel=3D"noreferrer noreferrer" =
target=3D"_blank">aleszlucero@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Instance-level property registration via object_property_add*() is<br>
&gt; deprecated in favor of class-level registration in class_init (see<br>
&gt; include/qom/object.h).<br>
&gt;<br>
&gt; Move all property registrations from colo_compare_init() to<br>
&gt; colo_compare_class_init(), replacing the iothread link pointer with<br=
>
&gt; offsetof(CompareState, iothread). Drop the now-redundant<br>
&gt; colo_compare_init() callback as QOM zero-initializes instance state<br=
>
&gt; (leaving vnet_hdr false by default).<br>
&gt;<br>
&gt; Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero &lt;<a href=3D"mail=
to:aleszlucero@gmail.com" rel=3D"noreferrer noreferrer" target=3D"_blank">a=
leszlucero@gmail.com</a>&gt;<br>
<br>
Reviewed-by: Zhang Chen &lt;<a href=3D"mailto:zhangckid@gmail.com" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">zhangckid@gmail.com</a>&gt;<br>
<br>
Hi Jason, could you pick this up through the net tree?<br><br></blockquote>=
</div></div><div dir=3D"auto"><div dir=3D"auto"><br></div></div><div dir=3D=
"auto">Hi Jason, Paolo, Daniel,</div><div dir=3D"auto"><br></div><div dir=
=3D"auto">Gentle ping.</div><div dir=3D"auto"><br></div><div dir=3D"auto">J=
ason, have you already queued this patch?</div><div dir=3D"auto"><br></div>=
<div dir=3D"auto">Paolo, since this is a straightforward QOM property conve=
rsion, would you be willing to pick it up through your tree if Jason hasn&#=
39;t queued it yet?</div><div dir=3D"auto"><br></div><div dir=3D"auto">I&#3=
9;ve reviewed and tested the change, and I&#39;m happy for it to go through=
 either tree from the COLO Proxy side.</div><div dir=3D"auto"><br></div><di=
v dir=3D"auto">Thanks,</div><div dir=3D"auto">Chen</div><div dir=3D"auto"><=
br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><br>
Thanks,<br>
Chen<br>
<br>
<br>
&gt; ---<br>
&gt; Changes in v2:<br>
&gt; - Drop redundant colo_compare_init() since QOM zero-initializes vnet_h=
dr (Zhang Chen)<br>
&gt; - Link to v1: <a href=3D"https://lore.kernel.org/qemu-devel/20261204-c=
olo-compare-class-props-v1-1-e4c44a07c318@gmail.com" rel=3D"noreferrer nore=
ferrer noreferrer" target=3D"_blank">https://lore.kernel.org/qemu-devel/202=
61204-colo-compare-class-props-v1-1-e4c44a07c318@gmail.com</a><br>
&gt;<br>
&gt; To: <a href=3D"mailto:qemu-devel@nongnu.org" rel=3D"noreferrer norefer=
rer" target=3D"_blank">qemu-devel@nongnu.org</a><br>
&gt; Cc: Zhang Chen &lt;<a href=3D"mailto:zhangckid@gmail.com" rel=3D"noref=
errer noreferrer" target=3D"_blank">zhangckid@gmail.com</a>&gt;<br>
&gt; Cc: Li Zhijian &lt;<a href=3D"mailto:lizhijian@fujitsu.com" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">lizhijian@fujitsu.com</a>&gt;<br>
&gt; Cc: Jason Wang &lt;<a href=3D"mailto:jasowangio@gmail.com" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">jasowangio@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 net/colo-compare.c | 66 ++++++++++++++++++++++++++--------------=
--------------<br>
&gt;=C2=A0 1 file changed, 32 insertions(+), 34 deletions(-)<br>
&gt;<br>
&gt; diff --git a/net/colo-compare.c b/net/colo-compare.c<br>
&gt; index 9b04b28484..8d3e297c1e 100644<br>
&gt; --- a/net/colo-compare.c<br>
&gt; +++ b/net/colo-compare.c<br>
&gt; @@ -1354,41 +1354,40 @@ static void colo_compare_class_init(ObjectClas=
s *oc, const void *data)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 UserCreatableClass *ucc =3D USER_CREATABLE_CLASS(o=
c);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 ucc-&gt;complete =3D colo_compare_complete;<br>
&gt; -}<br>
&gt; -<br>
&gt; -static void colo_compare_init(Object *obj)<br>
&gt; -{<br>
&gt; -=C2=A0 =C2=A0 CompareState *s =3D COLO_COMPARE(obj);<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 object_property_add_str(obj, &quot;primary_in&quot;,<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_pri_indev, compare_set_pri_indev);=
<br>
&gt; -=C2=A0 =C2=A0 object_property_add_str(obj, &quot;secondary_in&quot;,<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_sec_indev, compare_set_sec_indev);=
<br>
&gt; -=C2=A0 =C2=A0 object_property_add_str(obj, &quot;outdev&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_outdev, compare_set_outdev);<br>
&gt; -=C2=A0 =C2=A0 object_property_add_link(obj, &quot;iothread&quot;, TYP=
E_IOTHREAD,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (Object **)&amp;s-&gt;iothread,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 object_property_allow_set_link,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 OBJ_PROP_LINK_STRONG);<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add_str(oc, &quot;primary_in&quot=
;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_pri_indev, co=
mpare_set_pri_indev);<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add_str(oc, &quot;secondary_in&qu=
ot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_sec_indev, co=
mpare_set_sec_indev);<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add_str(oc, &quot;outdev&quot;,<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_outdev, compa=
re_set_outdev);<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add_link(oc, &quot;iothread&quot;=
, TYPE_IOTHREAD,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0offsetof(CompareSta=
te, iothread),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0object_property_all=
ow_set_link,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0OBJ_PROP_LINK_STRON=
G);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 /* This parameter just for Xen COLO */<br>
&gt; -=C2=A0 =C2=A0 object_property_add_str(obj, &quot;notify_dev&quot;,<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_notify_dev, compare_set_notify_dev=
);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 object_property_add(obj, &quot;compare_timeout&quot;, &=
quot;uint64&quot;, &amp;uint64_type_info,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 compare_get_timeout,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 compare_set_timeout, NULL, NULL);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 object_property_add(obj, &quot;expired_scan_cycle&quot;=
, &quot;uint32&quot;, &amp;uint32_type_info,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 compare_get_expired_scan_cycle,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 compare_set_expired_scan_cycle, NULL, NULL);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 object_property_add(obj, &quot;max_queue_size&quot;, &q=
uot;uint32&quot;, &amp;uint32_type_info,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 get_max_queue_size,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 set_max_queue_size, NULL, NULL);<br>
&gt; -<br>
&gt; -=C2=A0 =C2=A0 s-&gt;vnet_hdr =3D false;<br>
&gt; -=C2=A0 =C2=A0 object_property_add_bool(obj, &quot;vnet_hdr_support&qu=
ot;, compare_get_vnet_hdr,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0compare_set_vnet_hdr);<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add_str(oc, &quot;notify_dev&quot=
;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_notify_dev,<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_set_notify_dev);<=
br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add(oc, &quot;compare_timeout&quo=
t;, &quot;uint64&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;uint64_type_info,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_timeout,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_set_timeout, NULL, NULL);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add(oc, &quot;expired_scan_cycle&=
quot;, &quot;uint32&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;uint32_type_info,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_get_expired_scan_cycle,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 compare_set_expired_scan_cycle, NULL, N=
ULL);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add(oc, &quot;max_queue_size&quot=
;, &quot;uint32&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;uint32_type_info,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 get_max_queue_size,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 set_max_queue_size, NULL, NULL);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 object_class_property_add_bool(oc, &quot;vnet_hdr_suppo=
rt&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0compare_get_vnet_hd=
r,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0compare_set_vnet_hd=
r);<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 void colo_compare_cleanup(void)<br>
&gt; @@ -1468,7 +1467,6 @@ static const TypeInfo colo_compare_info =3D {<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 .name =3D TYPE_COLO_COMPARE,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .parent =3D TYPE_OBJECT,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .instance_size =3D sizeof(CompareState),<br>
&gt; -=C2=A0 =C2=A0 .instance_init =3D colo_compare_init,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .instance_finalize =3D colo_compare_finalize,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .class_size =3D sizeof(CompareClass),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .class_init =3D colo_compare_class_init,<br>
&gt;<br>
&gt; ---<br>
&gt; base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011<br>
&gt; change-id: 20261204-colo-compare-class-props-3bfa37d9c32d<br>
&gt;<br>
&gt; Best regards,<br>
&gt; --<br>
&gt; Oscar Alejandro S=C3=A1nchez Lucero &lt;<a href=3D"mailto:aleszlucero@=
gmail.com" rel=3D"noreferrer noreferrer" target=3D"_blank">aleszlucero@gmai=
l.com</a>&gt;<br>
&gt;<br>
</blockquote></div></div></div>

--000000000000ade14a066333b97f--

