Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028740;
	b=Or0uzEl2zMMzTGrbb3J5mPqskSm+UWirycxuW2s6d0FhfPesqv70Nv5r8Tw/QP4L8Kzt
	 4s8d1LTaQIZNxH3eMUI9xaXa9aCqvBt13gHJSVh49SRyNUR1XoJRQZ8FaAmVHa3jeYDyA
	 HYTZJEZoLhGPOv3DK72VCXNmCHuc0hxP76DfLLBjzYX2ah6U0Hlga+b6y8p2xoAnEKaVA
	 71okmKZRrR6A+mlZ8buWATMvsBPeHt+ZY7izK776tU/zyYrgkqLo5LtLdyrCgvGHG2RUn
	 Yz7l2Mt3MRckA7KLHUDTdeWXNldsi4aoey1AIvoxAtleZ+s2KnFmZK8p4/Gqx9g9E2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W/s2MMvqaLrKJKeyqscFJUccIw6lW+wJFUbM5If6R0M=;
	b=Y+XrjnWAofDQxEroBW5xjwpHz6nHpOHG+27B0fYCp1UzdTG8W5uI1kH2DG7yqwaQfmiG
	 FKkBEzmrpmbfB3+eO3rSAMJYkks/0UASlliq0727yFn1vNTtI23qszkq8Z5tNBoyYkgav
	 zbW7agMvFvnhaKmVM1QiLMYQMy6cZe2Mfs/4G4qOwsJXz1YwfztUcw2NkNSioj8GNjpOy
	 l7jlR6i9UTe7Q2CVCmTy+sDbHAVp+SLSfD4SC9hGmMR/Tf7lrMQjsMPrXqSTlWotntRAE
	 FAQAa6dOSYtVY0j+x7Q07quxpRy5YgsprgutRiY+lR2UF9xeLUfQMCImoLIRISrshcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXcBEIjn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4956606A31A
	for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 22:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXcBEIjn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EEB31F01562;
	Fri, 11 Dec 2026 22:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028740;
	bh=W/s2MMvqaLrKJKeyqscFJUccIw6lW+wJFUbM5If6R0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXcBEIjnDfk9o2/UmForhwytaNuF5TS3fHogqBWenlVmlOAHMJ2/kGBKT2hj2voih
	 VlDKjoKO5NoQETHUujzuXjW/+0ciAyjLEiQJQhiCA8TOoC5OGJtVHMU7bXLlJ6MTRd
	 MpYMYY0kSitN8AXicQN597DzUVthVVVNI9Ku0tkkuaiX4oLWmfGh9RBeoU3/rci53P
	 sXuLRlPUe7RRTN/55PrIJH8JdiPuXjSbf7b7cfgNp13268MFyQ2fNHW5oFd8KWLivJ
	 pig48slNgs4StnEv7kcU2jl5iXjOZIiH6HdUVM/QR0Xi2ZUmqjUX9MtISokor7851F
	 lsnxtahIHyE4w==
Message-ID: <sashiko-outbox-264690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] integrity: ignore non-volatile MokListRT and MokListXRT
 variables
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5Z6Z8O8biBLw7xsdGVraW4=?= <ozgunkultekin@gmail.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>
Cc: keyrings@vger.kernel.org
In-Reply-To: <CAP2AQ-DuijHebgOkODLTxxqj-0ZTaA=fyi9VPBqS44bHxvkfGw@mail.gmail.com>
References: <CAP2AQ-DuijHebgOkODLTxxqj-0ZTaA=fyi9VPBqS44bHxvkfGw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 22:39:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] integrity: unremoved draft email header and cover letter in
  commit message
--

commit d5fa4760de7ddead95bc2ede0a0d1c1f3b6e927d
Author: =C3=96zg=C3=BCn K=C3=BCltekin <ozgunkultekin@gmail.com>

> integrity: ignore non-volatile MokListRT and MokListXRT variables
>
> Temporary section - remove before sending:
> Public patch recipients:
> To: jarkko@kernel.org, zohar@linux.ibm.com
> Cc: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org
> Private reproducer recipients (maintainers only, no public lists):
> To: jarkko@kernel.org, zohar@linux.ibm.com
> Before removing this section, verify that the sending mail client is
> configured according to Documentation/process/email-clients.rst.
> Do not put the reproducer or its run evidence on either public list.
>
> Hi,
>
> On a Secure Boot machine whose kernel is started without shim (a
> kernel or UKI signed by a key in db, as with sbctl or systemd-boot),
> root can make the kernel trust an attacker key for kexec on later
> boots. kexec_file_load() then accepts a kernel image signed by a key
> outside every Secure Boot database, while lockdown is at integrity.
> The plant persists across reboots.
>
> Version: mainline b3b75d4f18c4fe2f2be3cb718095483d46330808 (7.4.0-rc6
> plus the merge of 2026-12-10).
>
> Cause: load_moklist_certs() in security/integrity/platform_certs/
> load_uefi.c reads the MOKvar config table first and, when the table
> has no MokListRT entry, reads the UEFI variable MokListRT through
> get_cert_list(). That call passes NULL for the attributes, so a
> non-volatile variable created by the OS is accepted. shim's own copy
> is volatile (BS|RT, no NV) and rebuilt at each boot. The certificates
> go to .platform, which kexec_kernel_verify_pe_sig() uses as a second
> keyring. Introduced by 15ea0e1e3e18 ("efi: Import certificates from
> UEFI Secure Boot").
>
> Conditions: Secure Boot enforcing, kernel started without shim,
> CONFIG_LOAD_UEFI_KEYS, CONFIG_INTEGRITY_PLATFORM_KEYRING and
> CONFIG_KEXEC_SIG. Root in the initial namespace. Shim-booted systems
> are not affected.
>
> We found this issue using Wakefield. Following the AI-assisted report
> procedure, this fix and problem description are public. A tested
> reproducer and its run evidence are sent only in a separate message
> to the two maintainers; they must stay off the public lists.
>
> Testing: the pristine control rejected the attacker-signed image.
> Unpatched mainline b3b75d4f18c4, Fedora kernel-core 7.3.8-200.fc44
> and Fedora rawhide 7.4.0-rc6.261210g07aa4b02beee.49.fc46 accepted it
> in QEMU/OVMF Secure Boot tests with no network. Lockdown remained at
> integrity.
>
> Fix: the attached patch requests the variable attributes and ignores
> MokListRT and MokListXRT when NV is set. On the same mainline commit
> with the patch, the variable is rejected, the key is not loaded and
> kexec is rejected in every tested sequence. db still loads. Dropping
> the variable fallback and using only the MOKvar table would also work.
>
> I can test any revised patch you propose.
>
> Thanks,
> ozgun kultekin, wakefield (wakefield.co)
>
> shim creates MokListRT and MokListXRT at boot as copies of its MOK
> lists, with the BS and RT attributes and without NV.
> load_moklist_certs() falls back to the MokListRT variable when the
> MOKvar config table has no MokListRT entry, and does not look at the
> attributes. When the kernel is not started by shim (a db-enrolled
> kernel or UKI, as with sbctl or systemd-boot), nothing creates the
> variable, and a privileged OS can create it itself with NV|BS|RT
> through efivarfs. The next boot then imports the certificates in it
> into the .platform keyring, which kexec_file_load() uses to verify the
> kernel image signature, so root can make the kernel accept a kexec
> image signed by a key that is in no Secure Boot database.
>
> Request the attributes in get_cert_list() and, for MokListRT and
> MokListXRT, ignore a variable that has EFI_VARIABLE_NON_VOLATILE set.
> A variable that shim mirrors never has it. db and dbx are not
> affected, they are authenticated variables.
>
> Fixes: 15ea0e1e3e18 ("efi: Import certificates from UEFI Secure Boot")
> Signed-off-by: ozgun kultekin <ozgunkultekin@gmail.com>

[Severity: Low]
Should the "Temporary section - remove before sending:" block and the
email cover letter ("Hi," through "Thanks, ozgun kultekin, wakefield
(wakefield.co)") be stripped from the commit message?

Leaving them in puts internal recipient lists, submission instructions,
and cover-letter text referring to an attached patch and a different
mainline baseline into permanent git history ahead of the actual commit
description starting with "shim creates MokListRT and MokListXRT...".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAP2AQ-DuijHebgOkOD=
LTxxqj-0ZTaA=3Dfyi9VPBqS44bHxvkfGw@mail.gmail.com?part=3D1
