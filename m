Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538928;
	b=kX9SWIs00sSNbsSrMGEOHHRMYI9o9MW+0ox9A6Xpw2UtrU2Ig/rPOnVC5KPZu7ELQH2d
	 wivd5GGYInjrRK5K9PG0RZJw9lYxWILeQtlIYmZXpOJH5Y9u2FKSVS0fZ569/PToiFhrY
	 oZsHtHyRnkqG1RZuJbLXDV/UR9Umin1Yam9yGLq1lsHvZ+9HVvc/ovfmy+Sh44e4f+43W
	 AWPoPDJdsXcCOG8SyH5M/KD95cRzd5aGYYBtpgmHfc9Gk0xwGH0zj8r9C9HnXqRk+Wv1C
	 SwLdmwIiEL+XrQxeQDbu9TE6rB49mHmtKGj3WKy+54jghUuxVvHK1hKhWWW/s86Ns+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/8euj9tvvDHolBDQOzwC7sFK69A0Ff6K4zePNqW3cXM=;
	b=I3hJhpdq7oRSRgWsSn3gXOFTyl5Lk5gX57JXglwgiAQfK7HrE7SgHusSgKeYpOIr+hqF
	 ICAl7aM5py41qUFfi9BcpXWYxcEI5vo8Vxg2aKlHlwdu0iAZL8q5J3LkBg2kDX4MzQwoC
	 QriEyj+qwmHxF/9q0CGMyXw0KemVInw7HEdgnqIm+zTnpdxZ9ZWKS0MdSdMReWLQNCyZo
	 5vZ9j7UQWvgQNR2uiuxm2eUbKVITYvPLEbuInsruKCKQ+V/YswrHjKXCcgw3H9F6CEnSs
	 XIAHPuiAapoHAsOr6E5BWnK8sBAEzLF+XQc/IqTyiQX9XKrovN7FMhOuK2HePEBhJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em+qEjDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F56606A31D;
	Thu, 17 Dec 2026 20:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em+qEjDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C15B1F000E7;
	Thu, 17 Dec 2026 20:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538927;
	bh=/8euj9tvvDHolBDQOzwC7sFK69A0Ff6K4zePNqW3cXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Em+qEjDAKNH08tiS6/MeVHkdJfY2tvCK+DUQcdeReaKMLTuOLfupS1qDMeVhSyvUC
	 Lq+lmRApGSG3xbZHNvegjrMCPGaSOFdGC0HLKI9vvY2yoEw5XDfQT8rLnwi/VNUCvx
	 DCSklHdqJTYUGfnYWdnW3VDe3+RPsc5BWw10ixdnpjGi8hBgPNLzV2MJuoIIjNEL8b
	 4ypHIzPZi73RXQnSGZvTcIZenVtwhwNLSXoKjh6Dti0qoRZ6jra90xGYvoW7VUhjv5
	 ZOXIhh1u+BYXCWuqlepG0M/K103DIuJ8eflIDXJUCFQqtOT4sQkKo2iG4waQ260XTa
	 XMeogbJk5dwhQ==
Message-ID: <sashiko-outbox-276173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 13/15] selftests: test the seals of open files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri Slaby" <jirislaby@gmail.com>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-b4-ofd-seals-v2-13-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-13-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:22:06 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Low] selftests/ofd_seals: x86_64-only CONFIG_IA32_EMULATION in
  generic config
- [Low] selftests/ofd_seals: flags.c skips on any child signal instead
  of int80_works()
- [Low] selftests/ofd_seals: undersized struct ifconf passed to
  SIOCGSTAMP in ioctl.c
- [Low] selftests/ofd_seals: unchecked ptsname() NULL and errno clobber
  in ioctl.c
- [Low] selftests/ofd_seals: wrong Alpha/MIPS fallback syscall numbers
  in meta.c
- [Low] selftests/ofd_seals: leaked /tmp files on mid-setup failure in
  FIXTURE_SETUP
- [Low] selftests/ofd_seals: ofd_seals_required() breaks CLI and masks
  setup errors
--

commit 42db4e09501c75ef79a6e80b25391d5b4a1881cc
Author: Josef Bacik <josef@bacik.io>

selftests: test the seals of open files

This commit adds a new ofd_seals selftest suite exercising
F_OFD_ADD_SEALS, F_OFD_GET_SEALS, and the enforcement of
F_OFD_SEAL_REOPEN, F_OFD_SEAL_FLAGS, F_OFD_SEAL_META, and
F_OFD_SEAL_IOCTL.

> diff --git a/tools/testing/selftests/ofd_seals/config b/tools/testing/sel=
ftests/ofd_seals/config
> new file mode 100644
> index 0000000000000..b90b022fdf0a5
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/config
> @@ -0,0 +1,12 @@
> +CONFIG_DNOTIFY=3Dy
> +CONFIG_FHANDLE=3Dy
> +CONFIG_FILE_LOCKING=3Dy
> +CONFIG_IA32_EMULATION=3Dy

[Severity: Low]
Should CONFIG_IA32_EMULATION=3Dy be placed in a separate config.x86_64
fragment instead of the generic config file?

IA32_EMULATION only exists under arch/x86 with depends on X86_64.  Because
kselftest-merge merges every generic config file on all architectures,
merge_config.sh warns about a missing symbol on non-x86_64 targets and
fails in strict mode (-s).  Moving it to config.x86_64 matches how
kselftest-merge picks up per-architecture fragments via
config.$(UTS_MACHINE).

[ ... ]

> diff --git a/tools/testing/selftests/ofd_seals/flags.c b/tools/testing/se=
lftests/ofd_seals/flags.c
> new file mode 100644
> index 0000000000000..895c818390473
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/flags.c

[ ... ]

> +TEST_F(flags, the_32_bit_entry_points)
> +{
> +	int fl =3D fcntl(self->fd, F_GETFL);
> +	int status;
> +	pid_t child;
> +
> +	ASSERT_EQ(0, seal(self->fd, F_OFD_SEAL_FLAGS));
> +	child =3D fork();

[ ... ]

> +	ASSERT_EQ(child, waitpid(child, &status, 0));
> +	if (WIFSIGNALED(status))
> +		SKIP(return, "no 32-bit system calls here (signal %d)",
> +		     WTERMSIG(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));
> +}

[Severity: Low]
Can treating any WIFSIGNALED(status) in the test child as a skip mask
crashes during the compat checks?

If the child dies from an unexpected signal such as SIGSEGV during the
mmap() or 32-bit syscall sequence, the test reports a skip instead of a
failure.  Probing with int80_works() from ofd_seals_test.h first, as
ioctl.c and seals.c do, isolates missing IA32 emulation from test crashes.

Also, fl from fcntl(self->fd, F_GETFL) is used in bitwise OR operations
without first checking ASSERT_LE(0, fl).

[ ... ]

> diff --git a/tools/testing/selftests/ofd_seals/ioctl.c b/tools/testing/se=
lftests/ofd_seals/ioctl.c
> new file mode 100644
> index 0000000000000..c807310a3ade0
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/ioctl.c

[ ... ]

> +FIXTURE_SETUP(regular)
> +{
> +	strcpy(self->path, "/tmp/ofd_seals_ioctl.XXXXXX");
> +	self->fd =3D mkstemp(self->path);
> +	ASSERT_LE(0, self->fd);
> +	ASSERT_EQ(5, write(self->fd, "hello", 5));
> +	ASSERT_EQ(0, lseek(self->fd, 0, SEEK_SET));
> +}

[Severity: Low]
Does a failure in write() or lseek() here leave the temporary file behind
in /tmp?

In kselftest_harness.h, FIXTURE_TEARDOWN is skipped whenever an ASSERT_*
fails inside FIXTURE_SETUP, so self->path is never unlinked if setup fails
after mkstemp() succeeds (for example on ENOSPC).  FIXTURE_SETUP(meta) in
meta.c and FIXTURE_SETUP(reopen) in reopen.c have the same issue after
mkdtemp().

[ ... ]

> +TEST(unix_socket)
> +{
> +	struct ifconf ifc =3D { .ifc_len =3D 0 };
> +	int sv[2], n =3D -1, one =3D 1, zero =3D 0;

[ ... ]

> +	ASSERT_EQ(0, seal_ioctl(sv[0]));
> +	EXPECT_EQ(0, ioctl(sv[0], FIONREAD, &n));
> +	EXPECT_EQ(2, n);
> +	EXPECT_EQ(-1, ioctl(sv[0], SIOCGIFCONF, &ifc));
> +	EXPECT_EQ(EPERM, errno);
> +	EXPECT_EQ(-1, ioctl(sv[0], SIOCGSTAMP, &ifc));

[Severity: Low]
Can passing &ifc to SIOCGSTAMP overflow the stack buffer on 32-bit time64
targets if the seal check ever fails to reject the ioctl?

struct ifconf is 8 bytes on 32-bit architectures, whereas SIOCGSTAMP
expands to SIOCGSTAMP_NEW when sizeof(struct timeval) =3D=3D 16 and
sock_gettstamp() writes 16 bytes via put_timespec64().  Passing a struct
timeval variable avoids corrupting the stack on a test regression.

[ ... ]

> +	slave =3D open(ptsname(master), O_RDWR | O_NOCTTY);
> +	if (slave < 0)
> +		SKIP(return, "cannot open %s: %s", ptsname(master),
> +		     strerror(errno));

[Severity: Low]
What happens if ptsname(master) returns NULL here, or if the second call
to ptsname(master) overwrites errno before strerror(errno) is evaluated?

SKIP() passes its arguments directly to snprintf(), where a NULL %s
argument is undefined behavior and crashes on C libraries such as musl,
turning an intended skip into a failure.  Saving the result of
ptsname(master) once and checking it for NULL before calling open() avoids
both issues.

[ ... ]

> diff --git a/tools/testing/selftests/ofd_seals/meta.c b/tools/testing/sel=
ftests/ofd_seals/meta.c
> new file mode 100644
> index 0000000000000..c4cb67f9219dc
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/meta.c

[ ... ]

> +#ifndef __NR_fchmodat2
> +#define __NR_fchmodat2		452
> +#endif
> +#ifndef __NR_setxattrat
> +#define __NR_setxattrat		463
> +#define __NR_removexattrat	466
> +#endif
> +#ifndef __NR_file_getattr
> +#define __NR_file_getattr	468
> +#define __NR_file_setattr	469
> +#endif

[Severity: Low]
Are these fallback syscall numbers valid on Alpha and MIPS when building
against older headers?

Unlike filesystems/wrappers.h, these fallbacks hardcode the asm-generic
numbers without __alpha__ or _MIPS_SIM guards.  On Alpha, 452, 463, 466,
468, and 469 map to unrelated syscalls (mknodat, pselect6,
set_robust_list, splice, and sync_file_range) while the intended syscalls
are 562..579; on MIPS, syscall numbers require the __NR_Linux ABI offset.

[ ... ]

> diff --git a/tools/testing/selftests/ofd_seals/ofd_seals_test.h b/tools/t=
esting/selftests/ofd_seals/ofd_seals_test.h
> new file mode 100644
> index 0000000000000..e6d2d6f89ce1e
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/ofd_seals_test.h

[ ... ]

> +/* Skip all tests if the kernel does not have the seals. */
> +static void __attribute__((constructor)) ofd_seals_required(void)
> +{
> +	int fd =3D open("/dev/null", O_RDWR | O_CLOEXEC);
> +	int ret =3D fcntl(fd, F_OFD_GET_SEALS);
> +
> +	close(fd);
> +	if (ret >=3D 0)
> +		return;
> +	ksft_print_header();
> +	ksft_exit_skip("The kernel does not have F_OFD_GET_SEALS\n");
> +}

[Severity: Low]
Does calling ksft_exit_skip() from a constructor break kselftest_harness
command-line options like -l and -h on kernels without F_OFD_GET_SEALS?

Because ofd_seals_required() runs before main(), it exits before
test_harness_argv_check() can handle -l (list tests) or -h (help).

Also, open("/dev/null", O_RDWR | O_CLOEXEC) is not checked for failure
before calling fcntl() and close(), and any negative fcntl() return is
treated as a missing kernel feature rather than checking errno =3D=3D EINVA=
L,
which masks environment or LSM errors as a skip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D13
